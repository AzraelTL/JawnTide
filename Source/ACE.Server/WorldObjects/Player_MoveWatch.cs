using System;
using System.Collections.Concurrent;

using ACE.Server.Entity;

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
        private void MoveWatchNote(DateTime now, double elapsed, double along, double rise, bool keyDown, bool airborne, string kind, bool refused, ACE.Entity.Position at)
        {
            if (MoveWatch.IsEmpty)
                return;

            if (!MoveWatch.TryGetValue(Name.ToLowerInvariant(), out var entry))
                return;

            // run out: what it collected stays until /watchmove off
            if (now >= entry.Until)
                return;

            if (kind != null)
            {
                watchFlagged++;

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

            log.Warn($"[WATCH] MOVE name=\"{Name}\" acct=\"{Session?.Account}\" pace={pace:0.00} speed={speed:0.0} top={top:0.0} runSkill={hopRunSkill} secs={watchSeconds:0.0} metres={watchMetres:0.0} " +
                     $"peak={watchPeak:0.00} positions={watchPositions} key={watchKeySeconds / watchSeconds:0.00} air={watchAirSeconds / watchSeconds:0.00} rise={watchRise:0.0} flagged={watchFlagged} at={at.ToLOCString()}");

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
