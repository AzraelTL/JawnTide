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
    /// Four cases, measured over the ground from the position the client reported before this one (its own trail, so a
    /// server copy that has fallen behind for some other reason is not mistaken for a hop):
    ///  - standing: the client had no forward, backward or sidestep command in, was on the ground, and nothing was
    ///    playing out in the server's own copy of it (no swing, emote, turn, jump or walk-up), and its next position
    ///    is somewhere else, with no movement command received in between. A client that is about to move always
    ///    sends the movement command first, so lag cannot produce this.
    ///  - wall (hop_guard_walls): a move faster than it can run whose straight line goes through something solid
    ///    in the server's copy of the world.
    ///  - inside (hop_guard_walls): indoors, a move of any length that ends in a wall or outside every room, and the
    ///    server's own sweep to it is stopped on the way.
    ///  - speed: further than its fastest run allows. Time is banked while nothing arrives (lag) up to
    ///    hop_guard_seconds, so positions held up by a stall and arriving together are not refused; and one position
    ///    may not cover more than the time since the last one allows. A jump or a fall counts in full: a client sends
    ///    no positions while it is in the air.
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

        // movement commands (MoveToState) received, and how many had been when the last position was looked at.
        // Only the newest position is looked at each tick, so a key press and the position after it can arrive
        // together and be seen as one: a command since the last look means the character may have started moving
        private int hopCommands;
        private int hopCommandsSeen;

        // time in the interval before this one that its movement did not use up
        private double hopSpare;
        private double hopRate;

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

        // the last few accepted positions (seconds since the one before, metres over the ground), newest last.
        // Positions held up by a stall arrive in a bunch: judged one at a time the later ones look like hops,
        // judged over a few seconds they are ordinary running
        private const int HopTrailLength = 8;
        private const double HopTrailSeconds = 4.0;
        private readonly double[] hopTrailTime = new double[HopTrailLength];
        private readonly double[] hopTrailDistance = new double[HopTrailLength];
        private int hopTrailCount;

        // after a position is refused the client is sent back, but the positions it sent before that reached it are
        // still on their way. Each position carries the number of the last send-back the client has taken: until that
        // matches, a position is from before the send-back and is dropped without being judged again
        private ushort hopClientForceSequence;
        private DateTime hopAwaitUntil;
        private int hopAwaitDropped;
        private string hopAwaitResult = "";

        // set when the measuring started over at this position (teleport, portal, first position)
        private bool hopStartedOver;

        /// <summary>
        /// The send-back number the client put on the position or movement command it just sent
        /// </summary>
        public void HopGuardClientSequence(ushort forcePositionSequence)
        {
            hopClientForceSequence = forcePositionSequence;
        }

        /// <summary>
        /// TRUE once after the hop guard started its measuring over at the position being taken (read by the speed check,
        /// so both start over at the same positions)
        /// </summary>
        private bool HopGuardStartedOver()
        {
            var started = hopStartedOver;
            hopStartedOver = false;
            return started;
        }

        private void HopTrailAdd(double seconds, double metres)
        {
            if (hopTrailCount == HopTrailLength)
            {
                Array.Copy(hopTrailTime, 1, hopTrailTime, 0, HopTrailLength - 1);
                Array.Copy(hopTrailDistance, 1, hopTrailDistance, 0, HopTrailLength - 1);
                hopTrailCount--;
            }

            hopTrailTime[hopTrailCount] = seconds;
            hopTrailDistance[hopTrailCount] = metres;
            hopTrailCount++;
        }

        /// <summary>
        /// The time and distance of this position together with the ones just before it, back to HopTrailSeconds ago
        /// </summary>
        private (double seconds, double metres) HopTrailWith(double seconds, double metres)
        {
            seconds = Math.Min(seconds, HopTrailSeconds);

            for (var i = hopTrailCount - 1; i >= 0 && seconds < HopTrailSeconds; i--)
            {
                seconds += hopTrailTime[i];
                metres += hopTrailDistance[i];
            }

            return (Math.Min(seconds, HopTrailSeconds), metres);
        }

        /// <summary>
        /// One axis of a reported move: is it a whole landblock width (192 m) out, with the position sitting on the edge?
        /// </summary>
        private static bool HopGuardEdgeMismatch(float along, float coordinate)
        {
            return Math.Abs(Math.Abs(along) - 192.0f) <= 15.0f && (coordinate <= 0.5f || coordinate >= 191.5f);
        }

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

                // not a place: nothing to measure to, and not something to measure from next time
                if (newPosition.Cell == 0)
                    return false;

                var now = DateTime.UtcNow;

                var teleportStamp = LastTeleportStartTimestamp;

                if (teleportStamp != hopTeleportStamp || hopLast == default)
                {
                    // moved by the server, or the first position: nothing to compare with yet
                    hopTeleportStamp = teleportStamp;
                    hopTrailCount = 0;
                    hopAwaitUntil = default;
                    hopStartedOver = true;
                    HopGuardNote(now, false, 0.0, newPosition);
                    hopBudget = double.MaxValue;   // topped up to its cap on the next position
                    return false;
                }

                // sent back a moment ago, and this position is from before the client took that: it was already judged
                if (hopAwaitUntil != default)
                {
                    var taken = hopClientForceSequence == BitConverter.ToUInt16(Sequences.GetCurrentSequence(SequenceType.ObjectForcePosition), 0);

                    if (!taken && now < hopAwaitUntil && PropertyManager.GetBool("hop_guard_resync").Item)
                    {
                        // the time keeps counting from the send-back: the client is moving on from there meanwhile
                        hopAwaitDropped++;
                        return true;
                    }

                    hopAwaitResult = $" sync={(taken ? "ok" : "timeout")}:{hopAwaitDropped}";
                    hopAwaitUntil = default;
                    hopAwaitDropped = 0;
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
                hopRate = rate;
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

                // on the edge of a landblock a client can, for one position, name the next block with the old block's
                // coordinate (or the old block with the next one's): a leap of exactly one block width on paper. It is
                // not a place it moved to and nothing to judge, so it is left out and the next position is measured
                // from where this one would have been
                if (HopGuardEdgeMismatch(dx, newPosition.Pos.X) || HopGuardEdgeMismatch(dy, newPosition.Pos.Y))
                    return true;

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

                var commandSince = hopCommands != hopCommandsSeen;
                hopCommandsSeen = hopCommands;

                // in the air: a client sends no positions while it jumps or falls, so the whole gap is travel time
                // however long it is, not a stall to be capped
                var jumped = IsJumping || (now - LastJumpTime).TotalSeconds < elapsed + 2.0;
                var airborne = jumped || rise < -3.0;

                // what one position may cover: the time since the last one, plus what the interval before it left
                // unused (positions held up and arriving one after another), at the fastest run with headroom
                var burst = rate * (Math.Min(elapsed, 10.0) + Math.Min(hopSpare, 1.0)) + 3.0;

                if (airborne)
                    hopBudget = Math.Max(hopBudget, rate * Math.Min(elapsed, 10.0));

                var standingDistance = Math.Max(1.0, PropertyManager.GetDouble("hop_guard_standing_distance").Item);

                // from a standstill. Not counted: something still playing out in the server's own copy with no movement key
                // down (a swing, an emote, being carried along), sliding down a slope (a slide always loses height), and a
                // client reporting from where the server already has it (it was sent there)
                var keyDown = ((CurrentMoveToState?.RawMotionState?.Flags ?? (RawMotionFlags)0) & (RawMotionFlags.ForwardCommand | RawMotionFlags.SideStepCommand)) != 0;

                // a character that is on the move and goes silent for a few seconds has been running all that time: the
                // gap counts in full, not only up to hop_guard_seconds (that cap is for time banked standing still)
                if (keyDown || !hopPrevStanding)
                    hopBudget = Math.Max(hopBudget, rate * Math.Min(elapsed, 6.0));

                // over the last few seconds as a whole
                var (trailSeconds, trailMetres) = HopTrailWith(elapsed, along);
                var trailFits = trailMetres <= rate * trailSeconds + 3.0;
                var trailAtARun = trailMetres <= MovementFlags.MaxRunSpeed(hopRunSkill) * trailSeconds + 3.0;

                // positions coming in one after another about a second apart are a client that is moving, whatever the
                // server has for its keys. At no more than a run that is not a hop
                var streaming = elapsed <= 1.5 && along <= rate * elapsed + 1.0;

                // walking up to something to use or attack it is done at one and a half times a run (the charge), with
                // no key down, and the client can still be finishing it after the server's own copy has arrived.
                // A hop covers its distance in no time at all, so it never fits this
                var charging = along <= MovementFlags.MaxRunSpeed(hopRunSkill) * 1.5 * elapsed + 1.5;
                var playingOut = !keyDown && PhysicsObj != null && PhysicsObj.IsMovingOrAnimating;
                var sliding = rise < 0 && -rise >= along * 0.5;
                var atServerSpot = Location.Cell >> 16 == newPosition.Cell >> 16 && Location.SquaredDistanceTo(newPosition) <= standingDistance * standingDistance;

                if (hopPrevStanding && !commandSince && !keyDown && !serverMoving && !playingOut && !sliding && !atServerSpot && along > standingDistance && !streaming && !charging)
                {
                    kind = "standing";
                    allowed = standingDistance;
                }
                else if (along > hopBudget + 2.0)
                {
                    kind = "speed";
                    allowed = hopBudget + 2.0;
                }
                else if (along > burst && !airborne && !trailFits)
                {
                    kind = "speed";
                    allowed = burst;
                }

                // through something solid (hop_guard_walls). Only asked of a move that is faster than this character runs
                // for the time since its last position, so ordinary movement is never checked. The server sweeps the
                // straight line from its own copy to the reported spot through its own copy of the world
                var wallMode = PropertyManager.GetLong("hop_guard_walls").Item;
                var reached = along;

                if (kind != "standing" && wallMode > 0 && along >= 5.0 && along > rate * (Math.Max(elapsed, 0.25) + Math.Min(hopSpare, 1.0)) + 3.0
                    && !jumped && (now - LastJumpTime).TotalSeconds >= 4.0 && !sliding && !trailAtARun)
                {
                    var shortBy = HopGuardPathShortBy(newPosition, along);

                    if (shortBy != null && shortBy.Value > Math.Max(3.0, along * 0.3))
                    {
                        kind = "wall";
                        reached = Math.Max(0.0, along - shortBy.Value);
                        allowed = reached;
                    }
                }

                // indoors, at a spot that is inside none of the rooms (hop_guard_walls): in a wall, or in the nothing behind
                // one. Asked of every indoor move however short. Both must agree: the spot is in no room, and the
                // server's own sweep to it is stopped on the way
                if (kind == null && wallMode > 0 && (newPosition.Cell & 0xFFFF) >= 0x100 && along + Math.Abs(rise) > 0.3
                    && HopGuardOutsideRooms(newPosition))
                {
                    var shortBy = HopGuardPathShortBy(newPosition, along, true);

                    if (shortBy != null && shortBy.Value > 0.75)
                    {
                        kind = "inside";
                        reached = Math.Max(0.0, along - shortBy.Value);
                        allowed = reached;
                    }
                }

                if (kind == null)
                {
                    MoveWatchNote(now, elapsed, along, rise, keyDown, airborne, null, false, newPosition);
                    HopTrailAdd(elapsed, along);
                    HopGuardNote(now, HopGuardStanding(clientContact, serverMoving), along, newPosition);
                    return false;
                }

                var refuse = kind == "standing" ? mode >= 2 : kind == "wall" || kind == "inside" ? wallMode >= 2 : mode >= 3;

                MoveWatchNote(now, elapsed, along, rise, keyDown, airborne, kind, refuse, newPosition);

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
                             $"rise={rise:0.0}m maxSpeed={MovementFlags.MaxRunSpeed(hopRunSkill):0.0} runSkill={hopRunSkill} in10s={hopChain} cmd={(commandSince ? 1 : 0)} key={(keyDown ? 1 : 0)} air={(airborne ? 1 : 0)} refused={(refuse ? 1 : 0)}{(more > 0 ? $" more={more}" : "")}{hopAwaitResult} " +
                             $"from=0x{hopRefCell:X8} [{hopRefX:0.0} {hopRefY:0.0} {hopRefZ:0.0}] to={newPosition.ToLOCString()}");

                    hopAwaitResult = "";
                }
                else
                    hopHeldBack++;

                if (!refuse)
                {
                    HopTrailAdd(elapsed, along);
                    HopGuardNote(now, HopGuardStanding(clientContact, serverMoving), along, newPosition);
                    return false;
                }

                // the time still counts towards the next position; the distance was not travelled.
                // The client is sent to where the server has it, so that is where its next position is measured from
                hopLast = now;
                hopSpare = 0.0;
                hopRefCell = Location.Cell;
                hopRefX = Location.Pos.X;
                hopRefY = Location.Pos.Y;
                hopRefZ = Location.Pos.Z;

                hopTrailCount = 0;

                Sequences.GetNextSequence(SequenceType.ObjectForcePosition);
                SendUpdatePosition();

                // what the client sent before this reaches it is dropped, for at most this long
                hopAwaitUntil = now.AddSeconds(2.0);
                hopAwaitDropped = 0;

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
        /// How far short of the reported spot the server's own sweep through the world ends (over the ground).
        /// Null = could not be judged (the server's copy is not where the client's last position was)
        /// </summary>
        private double? HopGuardPathShortBy(ACE.Entity.Position newPosition, double along, bool withHeight = false)
        {
            var po = PhysicsObj;

            if (po == null || po.CurCell == null || po.Position == null)
                return null;

            var from = new Physics.Common.Position(po.Position);
            var to = new Physics.Common.Position(newPosition);

            // the sweep starts at the server's copy: only meaningful when that is about where the client's last position was
            var fromCopy = Math.Sqrt(from.Distance2DSquared(to));

            if (Math.Abs(fromCopy - along) > 6.0)
                return null;

            var trans = po.transition_world_only(from, to);

            // withHeight: a spot straight above or below counts too (into a floor or a ceiling)
            if (trans == null)
                return withHeight ? from.Distance(to) : fromCopy;

            return withHeight ? trans.SpherePath.CurPos.Distance(to) : Math.Sqrt(trans.SpherePath.CurPos.Distance2DSquared(to));
        }

        // heights above the feet the spot is tried at: all of them must be outside every room
        private static readonly float[] hopInsideHeights = { 0.15f, 0.5f, 1.0f };

        /// <summary>
        /// TRUE = an indoor position that is inside none of the rooms of its landblock, at any of the heights tried.
        /// The room the client names is tried first, so a position in the open costs three lookups
        /// </summary>
        private static bool HopGuardOutsideRooms(ACE.Entity.Position pos)
        {
            var rooms = Physics.Util.AdjustCell.Get(pos.Cell >> 16)?.EnvCells;

            // nothing to judge by
            if (rooms == null || rooms.Count == 0)
                return false;

            var index = (int)(pos.Cell & 0xFFFF) - 0x100;
            var named = index >= 0 && index < rooms.Count && rooms[index].ID == pos.Cell ? rooms[index] : null;

            foreach (var height in hopInsideHeights)
            {
                var point = new System.Numerics.Vector3(pos.Pos.X, pos.Pos.Y, pos.Pos.Z + height);

                if (named != null && named.point_in_cell(point))
                    return false;
            }

            foreach (var height in hopInsideHeights)
            {
                var point = new System.Numerics.Vector3(pos.Pos.X, pos.Pos.Y, pos.Pos.Z + height);

                foreach (var room in rooms)
                    if (room != named && room.point_in_cell(point))
                        return false;
            }

            return true;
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
            // the part of this interval the movement did not need, at the pace it is allowed
            var took = hopLast == default ? 0.0 : Math.Max(0.0, (now - hopLast).TotalSeconds);
            hopSpare = hopRate > 0 ? Math.Max(0.0, took - travelled / hopRate) : 0.0;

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
