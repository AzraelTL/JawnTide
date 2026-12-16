using System;

using ACE.Entity.Enum;
using ACE.Server.Entity;
using ACE.Server.Managers;
using ACE.Server.Network.Structure;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide: [FLAG] lines in the server log for staff (setting cheat_flag_log). See Ops/CHEAT-FLAGS.md.
    /// Log only: nothing here changes what the server accepts, what the client is sent or what other players see
    /// </summary>
    partial class Player
    {
        private enum MovementFlagKind
        {
            Jump,
            Speed
        }

        /// <summary>
        /// At most one line per player and kind in this many seconds; the rest are counted and shown on the next line as more=
        /// </summary>
        private const double MovementFlagLogEverySeconds = 10.0;

        private readonly MovementFlags movementFlags = new MovementFlags();

        private readonly DateTime[] movementFlagNextLog = new DateTime[2];
        private readonly int[] movementFlagHeldBack = new int[2];

        private double? movementFlagTeleportStamp;

        private uint movementFlagTrailCell;

        private System.Numerics.Vector3 movementFlagTrail;
        private DateTime movementFlagNextError;

        private static bool MovementFlagsOn => PropertyManager.GetBool("cheat_flag_log").Item;

        /// <summary>
        /// Staff characters are left out
        /// </summary>
        private bool MovementFlagsApply => !IsPlussed && Session != null;

        private void SampleMovementFlagSkills(DateTime now)
        {
            movementFlags.NextSkillSample = now.AddSeconds(0.5);

            movementFlags.NoteSkills(now, GetCreatureSkill(Skill.Run).Current, GetCreatureSkill(Skill.Jump).Current);
        }

        /// <summary>
        /// Called on the player's tick: keeps the recent highest Run and Jump skill
        /// </summary>
        private void MovementFlagTick()
        {
            var now = DateTime.UtcNow;

            if (now < movementFlags.NextSkillSample)
                return;

            try
            {
                if (MovementFlagsOn && MovementFlagsApply)
                    SampleMovementFlagSkills(now);
                else
                    movementFlags.NextSkillSample = now.AddSeconds(5.0);
            }
            catch (Exception ex)
            {
                MovementFlagError(ex);
            }
        }

        /// <summary>
        /// A jump as the client sent it
        /// </summary>
        private void CheckJumpFlag(JumpPack jump)
        {
            try
            {
                if (!MovementFlagsOn || !MovementFlagsApply)
                    return;

                // the skills as they are right now: a jump can follow straight after a skill went up
                SampleMovementFlagSkills(DateTime.UtcNow);

                var details = movementFlags.CheckJump(jump.Velocity, jump.Extent, PropertyManager.GetDouble("cheat_flag_jump_ratio").Item);

                if (details != null)
                    WriteMovementFlag(MovementFlagKind.Jump, "JUMP", details + $" power={jump.Extent:0.00}");
            }
            catch (Exception ex)
            {
                MovementFlagError(ex);
            }
        }

        /// <summary>
        /// Called when a position has been accepted, just before Location takes it.
        /// fromClient = it is a position the client reported (not a teleport)
        /// </summary>
        private void CheckPositionFlag(ACE.Entity.Position newPosition, bool fromClient)
        {
            try
            {
                if (!MovementFlagsOn)
                    return;

                var now = DateTime.UtcNow;

                // any teleport since the last position starts the measuring over
                var teleportStamp = LastTeleportStartTimestamp;
                var teleported = teleportStamp != movementFlagTeleportStamp;

                movementFlagTeleportStamp = teleportStamp;

                // the hop guard started over at this very position (it saw the character as moved by the server): so does this
                var startedOver = HopGuardStartedOver();

                if (!fromClient || teleported || startedOver || Location == null || newPosition == null || newPosition.Cell == 0 || !MovementFlagsApply)
                {
                    movementFlags.Reset(now);
                    movementFlagTrailCell = fromClient && newPosition != null ? newPosition.Cell : 0;
                    movementFlagTrail = newPosition?.Pos ?? default;
                    return;
                }

                if (now >= movementFlags.NextSkillSample)
                    SampleMovementFlagSkills(now);

                // measured from the position the client reported before this one, not from the server's copy: a copy the
                // server has moved on its own in the meantime is not distance the client travelled
                var fromCell = movementFlagTrailCell != 0 ? movementFlagTrailCell : Location.Cell;
                var from = movementFlagTrailCell != 0 ? movementFlagTrail : Location.Pos;

                movementFlagTrailCell = newPosition.Cell;
                movementFlagTrail = newPosition.Pos;

                // a landblock is 192 m wide
                var dx = newPosition.Pos.X - from.X;
                var dy = newPosition.Pos.Y - from.Y;
                var dz = newPosition.Pos.Z - from.Z;

                var blockFrom = fromCell >> 16;
                var blockTo = newPosition.Cell >> 16;

                if (blockFrom != blockTo)
                {
                    dx += ((int)(blockTo >> 8) - (int)(blockFrom >> 8)) * 192.0f;
                    dy += ((int)(blockTo & 0xFF) - (int)(blockFrom & 0xFF)) * 192.0f;
                }

                var along = MathF.Sqrt(dx * dx + dy * dy);
                var descent = dz < 0.0f ? -dz : 0.0f;

                var details = movementFlags.NoteReport(now, along, descent, PropertyManager.GetDouble("cheat_flag_speed_ratio").Item);

                if (details != null)
                    WriteMovementFlag(MovementFlagKind.Speed, "SPEED", details, newPosition);
            }
            catch (Exception ex)
            {
                MovementFlagError(ex);
            }
        }

        private void WriteMovementFlag(MovementFlagKind kind, string label, string details, ACE.Entity.Position at = null)
        {
            var i = (int)kind;
            var now = DateTime.UtcNow;

            if (now < movementFlagNextLog[i])
            {
                movementFlagHeldBack[i]++;
                return;
            }

            movementFlagNextLog[i] = now.AddSeconds(MovementFlagLogEverySeconds);

            var more = movementFlagHeldBack[i];
            movementFlagHeldBack[i] = 0;

            at ??= Location;

            log.Warn($"[FLAG] {label} name=\"{Name}\" acct=\"{Session?.Account}\" pk={(FastTick ? 1 : 0)}{details}{(more > 0 ? $" more={more}" : "")} loc={at?.ToLOCString()}");
        }

        private void MovementFlagError(Exception ex)
        {
            // never in the way of movement handling, and never a flood
            var now = DateTime.UtcNow;

            if (now < movementFlagNextError)
                return;

            movementFlagNextError = now.AddMinutes(5);

            log.Error($"[FLAG] check failed for {Name}: {ex.Message}");
        }
    }
}
