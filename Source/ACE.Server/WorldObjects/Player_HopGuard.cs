using System;

using ACE.Entity.Enum;
using ACE.Server.Entity;
using ACE.Server.Managers;
using ACE.Server.Network.Enum;
using ACE.Server.Network.Sequence;
using ACE.Server.Network.Structure;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide: refuses a position from the client that the character could not have reached by moving
    /// (setting hop_guard). See Ops/CHEAT-FLAGS.md.
    ///
    /// Two cases, measured over the ground from the position the client reported before this one (its own trail, so a
    /// server copy that has fallen behind for some other reason is not mistaken for a hop):
    ///  - standing: the client had no forward, backward or sidestep command in, was on the ground, and nothing was
    ///    playing out in the server's own copy of it (no swing, emote, turn, jump or walk-up), and its next position
    ///    is somewhere else. A client that is about to move always sends the movement command first, from where it
    ///    stands, so lag cannot produce this.
    ///  - speed: further than its fastest run allows. Time is banked while nothing arrives (lag) up to
    ///    hop_guard_seconds, so positions held up by a stall and arriving together are not refused.
    ///
    /// A refused position leaves the server's copy where it was and sends the client back there.
    /// Teleports, portals, recalls, death and logging in start the measuring over. Staff characters are left out.
    /// </summary>
    partial class Player
    {
        private DateTime hopLast;
        private bool hopPrevStanding;
        private double hopBudget;
        private double? hopTeleportStamp;
        private DateTime hopServerMoved;

        // the position the client reported last (or where it was sent back to)
        private uint hopRefCell;
        private float hopRefX, hopRefY, hopRefZ;

        private uint hopRunSkill;
        private DateTime hopRunSkillTime;

        private DateTime hopNextLog;
        private int hopHeldBack;
        private DateTime hopChainStart;
        private int hopChain;

        private DateTime hopNextError;

        /// <summary>
        /// Called with a position the client reported, before anything takes it. TRUE = refuse it
        /// </summary>
        private bool HopGuardRefuses(ACE.Entity.Position newPosition, bool? clientContact)
        {
            try
            {
                var mode = PropertyManager.GetLong("hop_guard").Item;

                if (mode <= 0 || IsPlussed || Session == null || Location == null || newPosition == null)
                {
                    hopLast = default;
                    return false;
                }

                var now = DateTime.UtcNow;

                var teleportStamp = LastTeleportStartTimestamp;

                if (teleportStamp != hopTeleportStamp || hopLast == default)
                {
                    // moved by the server, or the first position: nothing to compare with yet
                    hopTeleportStamp = teleportStamp;
                    HopGuardNote(now, false, 0.0, newPosition);
                    hopBudget = double.MaxValue;   // topped up to its cap on the next position
                    return false;
                }

                // the fastest this character can run, with the highest Run skill it has had in the last 20 seconds
                var run = GetCreatureSkill(Skill.Run).Current;

                if (run >= hopRunSkill || (now - hopRunSkillTime).TotalSeconds > 20.0)
                {
                    hopRunSkill = run;
                    hopRunSkillTime = now;
                }

                var ratio = Math.Max(1.0, PropertyManager.GetDouble("hop_guard_ratio").Item);
                var rate = MovementFlags.MaxRunSpeed(hopRunSkill) * ratio;
                var cap = Math.Max(10.0, rate * Math.Max(0.5, PropertyManager.GetDouble("hop_guard_seconds").Item));

                var elapsed = Math.Max(0.0, (now - hopLast).TotalSeconds);

                hopBudget = Math.Min(cap, hopBudget + elapsed * rate);

                // over the ground; a landblock is 192 m wide
                var dx = newPosition.Pos.X - hopRefX;
                var dy = newPosition.Pos.Y - hopRefY;

                var blockFrom = hopRefCell >> 16;
                var blockTo = newPosition.Cell >> 16;

                if (blockFrom != blockTo)
                {
                    dx += ((int)(blockTo >> 8) - (int)(blockFrom >> 8)) * 192.0f;
                    dy += ((int)(blockTo & 0xFF) - (int)(blockFrom & 0xFF)) * 192.0f;
                }

                var along = Math.Sqrt(dx * dx + dy * dy);
                var rise = newPosition.Pos.Z - hopRefZ;

                // the server is moving it (walking up to something to use or attack it), or it jumped
                // or it is attacking: a melee attacker is carried along with a target that moves
                var serverMoving = IsPlayerMovingTo || IsPlayerMovingTo2 || IsJumping || (now - LastJumpTime).TotalSeconds < 4.0 || Attacking
                    || (PhysicsObj?.PositionManager?.StickyManager?.TargetID ?? 0) != 0;

                if (serverMoving)
                    hopServerMoved = now;
                else if ((now - hopServerMoved).TotalSeconds < 2.0)
                    serverMoving = true;

                string kind = null;
                var allowed = 0.0;

                var standingDistance = Math.Max(1.0, PropertyManager.GetDouble("hop_guard_standing_distance").Item);

                // from a standstill. Not counted: something still playing out in the server's own copy with no movement key
                // down (a swing, an emote, being carried along), sliding down a slope (a slide always loses height), and a
                // client reporting from where the server already has it (it was sent there)
                var keyDown = ((CurrentMoveToState?.RawMotionState?.Flags ?? (RawMotionFlags)0) & (RawMotionFlags.ForwardCommand | RawMotionFlags.SideStepCommand)) != 0;
                var playingOut = !keyDown && PhysicsObj != null && PhysicsObj.IsMovingOrAnimating;
                var sliding = rise < 0 && -rise >= along * 0.5;
                var atServerSpot = Location.Cell >> 16 == newPosition.Cell >> 16 && Location.SquaredDistanceTo(newPosition) <= standingDistance * standingDistance;

                if (hopPrevStanding && !serverMoving && !playingOut && !sliding && !atServerSpot && along > standingDistance)
                {
                    kind = "standing";
                    allowed = standingDistance;
                }
                else if (along > hopBudget + 2.0)
                {
                    kind = "speed";
                    allowed = hopBudget + 2.0;
                }

                if (kind == null)
                {
                    HopGuardNote(now, HopGuardStanding(clientContact, serverMoving), along, newPosition);
                    return false;
                }

                var refuse = kind == "standing" ? mode >= 2 : mode >= 3;

                // several in a row a moment apart is what the tool does when it is sent back
                if ((now - hopChainStart).TotalSeconds > 10.0)
                {
                    hopChainStart = now;
                    hopChain = 0;
                }

                hopChain++;

                if (now >= hopNextLog)
                {
                    hopNextLog = now.AddSeconds(5.0);

                    var more = hopHeldBack;
                    hopHeldBack = 0;

                    log.Warn($"[FLAG] HOP name=\"{Name}\" acct=\"{Session?.Account}\" pk={(FastTick ? 1 : 0)} kind={kind} moved={along:0.0}m in={elapsed:0.00}s allowed={allowed:0.0}m " +
                             $"rise={rise:0.0}m maxSpeed={MovementFlags.MaxRunSpeed(hopRunSkill):0.0} runSkill={hopRunSkill} in10s={hopChain} refused={(refuse ? 1 : 0)}{(more > 0 ? $" more={more}" : "")} " +
                             $"from=0x{hopRefCell:X8} [{hopRefX:0.0} {hopRefY:0.0} {hopRefZ:0.0}] to={newPosition.ToLOCString()}");
                }
                else
                    hopHeldBack++;

                if (!refuse)
                {
                    HopGuardNote(now, HopGuardStanding(clientContact, serverMoving), along, newPosition);
                    return false;
                }

                // the time still counts towards the next position; the distance was not travelled.
                // The client is sent to where the server has it, so that is where its next position is measured from
                hopLast = now;
                hopRefCell = Location.Cell;
                hopRefX = Location.Pos.X;
                hopRefY = Location.Pos.Y;
                hopRefZ = Location.Pos.Z;

                Sequences.GetNextSequence(SequenceType.ObjectForcePosition);
                SendUpdatePosition();

                return true;
            }
            catch (Exception ex)
            {
                // never in the way of movement handling, and never a flood
                var now = DateTime.UtcNow;

                if (now >= hopNextError)
                {
                    hopNextError = now.AddMinutes(5);
                    log.Error($"[FLAG] hop guard failed for {Name}: {ex.Message}");
                }

                return false;
            }
        }

        /// <summary>
        /// Standing: on the ground, no command that moves it over the ground, and nothing on the server moving it
        /// </summary>
        private bool HopGuardStanding(bool? clientContact, bool serverMoving)
        {
            if (serverMoving || !(clientContact ?? LastContact))
                return false;

            var raw = CurrentMoveToState?.RawMotionState;

            if (raw == null)
                return false;

            if ((raw.Flags & (RawMotionFlags.ForwardCommand | RawMotionFlags.SideStepCommand)) != 0)
                return false;

            // anything still playing out in the server's own copy: carrying speed, a swing, an emote, a turn
            if (PhysicsObj == null || PhysicsObj.IsMovingOrAnimating)
                return false;

            return true;
        }

        private void HopGuardNote(DateTime now, bool standing, double travelled, ACE.Entity.Position reported)
        {
            hopLast = now;
            hopPrevStanding = standing;

            hopRefCell = reported.Cell;
            hopRefX = reported.Pos.X;
            hopRefY = reported.Pos.Y;
            hopRefZ = reported.Pos.Z;

            if (hopBudget != double.MaxValue)
                hopBudget = Math.Max(0.0, hopBudget - travelled);
        }
    }
}
