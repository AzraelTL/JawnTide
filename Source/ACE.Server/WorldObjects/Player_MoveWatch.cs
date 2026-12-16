using System;
using System.Collections.Concurrent;

using ACE.Entity.Enum;
using ACE.Server.Entity;
using ACE.Server.Managers;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide: /watchmove. Records how fast one named character covers ground, against the fastest it can run,
    /// in windows of a few seconds of movement. Nothing is refused and the character is told nothing.
    /// Measured from the positions its client reports, in the same place as hop_guard (so hop_guard must be on).
    /// See Ops/CHEAT-FLAGS.md.
    /// </summary>
    partial class Player
    {
        public class MoveWatchEntry
        {
            public string Name;
            public DateTime Until;

            // windows by pace against the fastest run: under 0.90, to 1.00, to 1.05, to 1.10, to 1.20, to 1.30, over
            public readonly int[] Buckets = new int[7];
            public int Windows;
            public double PaceSum;
            public double PaceMax;
            public double Metres;
            public double Seconds;
            public int Flagged;
            public DateTime? First;
            public DateTime? Last;

            // jumps
            public int Jumps;
            public double PowerSum;
            public long CostSum;
            public int Stronger;        // left the ground faster than the power it claimed gives
            public int NoPower;         // claimed no power at all and still left the ground
            public int Full;            // at 90% or more of a full-power jump
            public int OutOfStamina;    // jumped with less stamina than the jump cost
            // full-speed jumps by the time on the ground before them: under 0.25 s, to 0.5, to 1.0, longer
            public readonly int[] FullGround = new int[4];
            public double StrongerWorst;
        }

        public static readonly double[] MoveWatchEdges = { 0.90, 1.00, 1.05, 1.10, 1.20, 1.30 };

        /// <summary>
        /// Watched characters by lower-case name. Kept in memory only: a restart ends every watch
        /// </summary>
        public static readonly ConcurrentDictionary<string, MoveWatchEntry> MoveWatch = new ConcurrentDictionary<string, MoveWatchEntry>();

        private const double MoveWatchWindow = 5.0;

        private double watchSeconds;
        private double watchMetres;
        private double watchPeak;
        private double watchKeySeconds;
        private double watchAirSeconds;
        private double watchRise;
        private int watchPositions;
        private int watchFlagged;

        /// <summary>
        /// One position from the client: seconds since the one before, metres over the ground, and whether the
        /// hop guard objected to it (kind) and refused it
        /// </summary>
        private DateTime watchLastJump;
        private float watchLastJumpUp;

        /// <summary>
        /// A jump as the client sent it, with the stamina the server is about to take for it
        /// </summary>
        private void MoveWatchJump(Network.Structure.JumpPack jump, float power, float burden, int staminaCost, bool penalty)
        {
            if (jump == null)
                return;

            var now = DateTime.UtcNow;

            // a watched character, or everyone (move_log 1 or higher; staff with a + are left out)
            MoveWatchEntry entry = null;

            if (!MoveWatch.IsEmpty && MoveWatch.TryGetValue(Name.ToLowerInvariant(), out var found) && now < found.Until)
                entry = found;

            if (entry == null && (IsPlussed || PropertyManager.GetLong("move_log").Item < 1))
                return;

            var jumpSkill = GetCreatureSkill(Skill.Jump).Current;
            var runSkill = GetCreatureSkill(Skill.Run).Current;

            var up = jump.Velocity.Z;
            var along = MathF.Sqrt(jump.Velocity.X * jump.Velocity.X + jump.Velocity.Y * jump.Velocity.Y);

            // what the power it claimed gives at this Jump skill and load, and what a full-power jump gives
            var upForPower = (float)Math.Sqrt(Physics.Animation.MovementSystem.GetJumpHeight(burden, jumpSkill, power, 1.0f) * MovementFlags.TwiceGravity);
            var upFull = (float)Math.Sqrt(Physics.Animation.MovementSystem.GetJumpHeight(burden, jumpSkill, 1.0f, 1.0f) * MovementFlags.TwiceGravity);

            var stronger = up > upForPower * 1.15f + 0.5f;
            var full = up >= upFull * 0.9f;
            var noPower = power < 0.001f && up > 1.0f;

            // since the jump before, and how much of that was on the ground: the time in the air of the jump before is
            // twice its upward speed over gravity on level ground, so this is an estimate
            var since = watchLastJump == default ? -1.0 : (now - watchLastJump).TotalSeconds;
            var ground = since < 0 ? -1.0 : Math.Max(0.0, since - 2.0 * Math.Max(0.0f, watchLastJumpUp) / (MovementFlags.TwiceGravity / 2.0));

            watchLastJump = now;
            watchLastJumpUp = up;

            var stamina = Stamina.Current;

            MoveLog.Write("JUMP", $"name=\"{Name}\" acct=\"{Session?.Account}\" power={power:0.00} up={up:0.0} upForPower={upForPower:0.0} upFull={upFull:0.0} " +
                     $"along={along:0.0} maxAlong={MovementFlags.MaxRunSpeed(runSkill):0.0} since={since:0.00} ground={ground:0.00} stamina={stamina} cost={staminaCost} " +
                     $"pk={(PKTimerActive ? 1 : 0)} penalty={(penalty ? 1 : 0)} jumpSkill={jumpSkill} runSkill={runSkill} burden={burden:0.00} stronger={(stronger ? 1 : 0)} full={(full ? 1 : 0)} watched={(entry != null ? 1 : 0)} at={Location?.ToLOCString()}");

            if (entry == null)
                return;

            lock (entry)
            {
                entry.Jumps++;
                entry.PowerSum += power;
                entry.CostSum += staminaCost;

                if (stronger)
                {
                    entry.Stronger++;
                    entry.StrongerWorst = Math.Max(entry.StrongerWorst, upForPower > 0 ? up / upForPower : 0);
                }

                if (noPower)
                    entry.NoPower++;

                if (stamina < staminaCost)
                    entry.OutOfStamina++;

                if (full)
                {
                    entry.Full++;

                    if (ground >= 0)
                        entry.FullGround[ground < 0.25 ? 0 : ground < 0.5 ? 1 : ground < 1.0 ? 2 : 3]++;
                }

                entry.First ??= now;
                entry.Last = now;
            }
        }

        private void MoveWatchNote(DateTime now, double elapsed, double along, double rise, bool keyDown, bool airborne, string kind, bool refused, ACE.Entity.Position at)
        {
            // a watched character, or everyone (move_log 2). Run out: what a watch collected stays until /watchmove off
            MoveWatchEntry entry = null;

            if (!MoveWatch.IsEmpty && MoveWatch.TryGetValue(Name.ToLowerInvariant(), out var found) && now < found.Until)
                entry = found;

            if (entry == null && PropertyManager.GetLong("move_log").Item < 2)
                return;

            if (kind != null)
            {
                watchFlagged++;

                if (entry != null)
                    lock (entry)
                        entry.Flagged++;
            }

            // a refused move was not made. Standing still, and a stall of several seconds, tell nothing about pace
            if (refused || along < 0.5 || elapsed <= 0.0 || elapsed > 3.0)
                return;

            var top = MovementFlags.MaxRunSpeed(hopRunSkill);

            if (top <= 0.0f)
                return;

            watchSeconds += elapsed;
            watchMetres += along;
            watchRise += rise;
            watchPositions++;

            if (keyDown)
                watchKeySeconds += elapsed;

            if (airborne)
                watchAirSeconds += elapsed;

            // one position on its own, when it spans long enough for the arrival times to mean something
            if (elapsed >= 0.5)
                watchPeak = Math.Max(watchPeak, along / elapsed / top);

            if (watchSeconds < MoveWatchWindow)
                return;

            var speed = watchMetres / watchSeconds;
            var pace = speed / top;

            MoveLog.Write("MOVE", $"name=\"{Name}\" acct=\"{Session?.Account}\" pace={pace:0.00} speed={speed:0.0} top={top:0.0} runSkill={hopRunSkill} secs={watchSeconds:0.0} metres={watchMetres:0.0} " +
                     $"peak={watchPeak:0.00} positions={watchPositions} key={watchKeySeconds / watchSeconds:0.00} air={watchAirSeconds / watchSeconds:0.00} rise={watchRise:0.0} flagged={watchFlagged} watched={(entry != null ? 1 : 0)} at={at.ToLOCString()}");

            if (entry != null)
            lock (entry)
            {
                var bucket = 0;

                while (bucket < MoveWatchEdges.Length && pace >= MoveWatchEdges[bucket])
                    bucket++;

                entry.Buckets[bucket]++;
                entry.Windows++;
                entry.PaceSum += pace;
                entry.PaceMax = Math.Max(entry.PaceMax, pace);
                entry.Metres += watchMetres;
                entry.Seconds += watchSeconds;
                entry.First ??= now;
                entry.Last = now;
            }

            watchSeconds = 0.0;
            watchMetres = 0.0;
            watchPeak = 0.0;
            watchKeySeconds = 0.0;
            watchAirSeconds = 0.0;
            watchRise = 0.0;
            watchPositions = 0;
            watchFlagged = 0;
        }
    }
}
