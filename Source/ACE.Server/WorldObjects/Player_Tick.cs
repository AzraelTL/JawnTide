using System;
using System.Collections.Generic;
using System.Linq;
using System.Numerics;

using ACE.Common;
using ACE.Database;
using ACE.DatLoader.Entity;
using ACE.Entity;
using ACE.Entity.Enum;
using ACE.Entity.Enum.Properties;
using ACE.Entity.Models;
using ACE.Server.Entity;
using ACE.Server.Entity.Actions;
using ACE.Server.Entity.TownControl;
using ACE.Server.Factories;
using ACE.Server.Managers;
using ACE.Server.Network.Enum;
using ACE.Server.Network.GameMessages.Messages;
using ACE.Server.Network.Sequence;
using ACE.Server.Network.Structure;
using ACE.Server.Physics;
using ACE.Server.Physics.Common;

namespace ACE.Server.WorldObjects
{
    partial class Player
    {
        private readonly ActionQueue actionQueue = new ActionQueue();

        private int initialAge;
        private DateTime initialAgeTime;

        private const double ageUpdateInterval = 7;
        private double nextAgeUpdateTime;

        private double houseRentWarnTimestamp;
        private const double houseRentWarnInterval = 3600;

        public void Player_Tick(double currentUnixTime)
        {
            if (CharacterSaveFailed)
            {
                // Boot the player as their Character object is not saving properly
                if (!IsLoggingOut)
                {
                    log.Error($"{Session.Player.Name} | 0x{Guid} | Account: {Account.AccountName} - disconnected for CharacterSaveFailed");
                    //Session.SendCharacterError(CharacterError.AccountLogin); // forces client to error screen
                    Session.Terminate(SessionTerminationReason.CharacterSaveFailed, new GameMessageCharacterError(CharacterError.AccountLogin));
                    //Session.LogOffPlayer(true);
                    CharacterSaveFailed = false;
                }
                return;
            }

            if (BiotaSaveFailed)
            {
                // Boot the player as their Biota object is not saving properly
                if (!IsLoggingOut)
                {
                    log.Error($"{Session.Player.Name} | 0x{Guid} | Account: {Account.AccountName} - disconnected for BiotaSaveFailed");
                    //Session.SendCharacterError(CharacterError.AccountLogin); // forces client to error screen
                    Session.Terminate(SessionTerminationReason.BiotaSaveFailed, new GameMessageCharacterError(CharacterError.AccountLogin));
                    //Session.LogOffPlayer(true);
                    BiotaSaveFailed = false;
                }
                return;
            }

            actionQueue.RunActions();

            if (nextAgeUpdateTime <= currentUnixTime)
            {
                nextAgeUpdateTime = currentUnixTime + ageUpdateInterval;

                if (initialAgeTime == DateTime.MinValue)
                {
                    initialAge = Age ?? 1;
                    initialAgeTime = DateTime.UtcNow;
                }

                Age = initialAge + (int)(DateTime.UtcNow - initialAgeTime).TotalSeconds;

                // In retail, this is sent every 7 seconds. If you adjust ageUpdateInterval from 7, you'll need to re-add logic to send this every 7s (if you want to match retail)
                Session.Network.EnqueueSend(new GameMessagePrivateUpdatePropertyInt(this, PropertyInt.Age, Age ?? 1));
            }

            if (FellowVitalUpdate && Fellowship != null)
            {
                Fellowship.OnVitalUpdate(this);
                FellowVitalUpdate = false;
            }

            if (House != null && PropertyManager.GetBool("house_rent_enabled").Item && House.HouseType == HouseType.Mansion)
            {
                if (houseRentWarnTimestamp > 0 && currentUnixTime > houseRentWarnTimestamp)
                {
                    HouseManager.GetHouse(House.Guid.Full, (house) =>
                    {
                        if (house != null && house.HouseStatus == HouseStatus.Active && !house.SlumLord.IsRentPaid())
                            Session.Network.EnqueueSend(new GameMessageSystemChat($"Warning!  You have not paid your maintenance costs for the last {(house.IsApartment ? "90" : "30")} day maintenance period.  Please pay these costs by this deadline or you will lose your house, and all your items within it.", ChatMessageType.Broadcast));
                    });

                    houseRentWarnTimestamp = Time.GetFutureUnixTime(houseRentWarnInterval);
                }
                else if (houseRentWarnTimestamp == 0)
                    houseRentWarnTimestamp = Time.GetFutureUnixTime(houseRentWarnInterval);
            }
        }

        private static readonly TimeSpan MaximumTeleportTime = TimeSpan.FromMinutes(5);

        /// <summary>
        /// Called every ~5 seconds for Players
        /// </summary>
        public override void Heartbeat(double currentUnixTime)
        {
            NotifyLandblocks();

            ManaConsumersTick();

            HandleTargetVitals();

            LifestoneProtectionTick();

            PK_DeathTick();

            MuleTick();     // JawnTide My Mule: leaves on PK tag, landblock change or distance

            // JawnTide: a busy state that hasn't ended in 2 minutes is stuck (an action that never finished); clear it
            if (IsBusy && (DateTime.UtcNow - BusySince).TotalSeconds >= 120 && PropertyManager.GetBool("stuck_state_auto_fix").Item)
                ClearStuckState(120);

            GagsTick();

            LoginGiftTick(currentUnixTime);     // JawnTide: one gift per account during a set window (login_gift_*)

            TownControlTick();

            BountyTick();

            if (IsArenaObserver)
            {
                if(!ArenaLocation.IsArenaLocation(Location))
                {
                    ArenaManager.ExitArenaObserverMode(this);
                }
            }

            PhysicsObj.ObjMaint.DestroyObjects();

            // Check if we're due for our periodic SavePlayer
            if (LastRequestedDatabaseSave == DateTime.MinValue)
                LastRequestedDatabaseSave = DateTime.UtcNow;

            if (LastRequestedDatabaseSave.AddSeconds(PlayerSaveIntervalSecs) <= DateTime.UtcNow)
                SavePlayerToDatabase();

            if (Teleporting && DateTime.UtcNow > Time.GetDateTimeFromTimestamp(LastTeleportStartTimestamp ?? 0).Add(MaximumTeleportTime))
            {
                if (Session != null)
                    Session.LogOffPlayer(true);
                else
                    LogOut();
            }

            if (PropertyManager.GetBool("enforce_player_movement").Item && !Teleporting)
            {
                if ((DateTime.UtcNow - LastPlayerMovementCheckTime).TotalSeconds >= 5 && !HasAnyMovement())
                {
                    LastPlayerMovementCheckTime = DateTime.UtcNow;
                    PrevMovementUpdateMaxSpeed = 0.0f;
                }
            }

            base.Heartbeat(currentUnixTime);
        }

        public static float MaxSpeed = 50;
        public static float MaxSpeedSq = MaxSpeed * MaxSpeed;

        public static bool DebugPlayerMoveToStatePhysics { get; set; } = false;

        /// <summary>
        /// Flag indicates if player is doing full physics simulation
        /// </summary>
        public bool FastTick => IsPKType;

        /// <summary>
        /// For advanced spellcasting / players glitching around during powersliding,
        /// the reason for this retail bug is from 2 different functions for player movement
        /// 
        /// The client's self-player uses DoMotion/StopMotion
        /// The server and other players on the client use apply_raw_movement
        ///
        /// When a 3+ button powerslide is performed, this bugs out apply_raw_movement,
        /// and causes the player to spin in place. With DoMotion/StopMotion, it performs a powerslide.
        ///
        /// With this option enabled (retail defaults to false), the player's position on the server
        /// will match up closely with the player's client during powerslides.
        ///
        /// Since the client uses apply_raw_movement to simulate the movement of nearby players,
        /// the other players will still glitch around on screen, even with this option enabled.
        ///
        /// If you wish for the positions of other players to be less glitchy, the 'MoveToState_UpdatePosition_Threshold'
        /// can be lowered to achieve that
        /// </summary>

        public void OnMoveToState(MoveToState moveToState)
        {
            HasPerformedActionsSinceLastMovementUpdate = true;

            // JawnTide (hop_guard): a movement command came in since the last position was looked at
            hopCommands++;

            if (!FastTick)
                return;

            if (DebugPlayerMoveToStatePhysics)
                Console.WriteLine(moveToState.RawMotionState);

            if (RecordCast.Enabled)
                RecordCast.OnMoveToState(moveToState);

            if (!PhysicsObj.IsMovingOrAnimating)
                PhysicsObj.UpdateTime = PhysicsTimer.CurrentTime;

            if (!PropertyManager.GetBool("client_movement_formula").Item || moveToState.StandingLongJump)
                OnMoveToState_ServerMethod(moveToState);
            else
                OnMoveToState_ClientMethod(moveToState);

            if (MagicState.IsCasting && MagicState.PendingTurnRelease && moveToState.RawMotionState.TurnCommand == 0)
                OnTurnRelease();
        }

        public void OnMoveToState_ClientMethod(MoveToState moveToState)
        {
            var rawState = moveToState.RawMotionState;
            var prevState = LastMoveToState?.RawMotionState ?? RawMotionState.None;

            var mvp = new Physics.Animation.MovementParameters();
            mvp.HoldKeyToApply = rawState.CurrentHoldKey;

            if (!PhysicsObj.IsMovingOrAnimating)
                PhysicsObj.UpdateTime = PhysicsTimer.CurrentTime;

            // ForwardCommand
            if (rawState.ForwardCommand != MotionCommand.Invalid)
            {
                // press new key
                if (prevState.ForwardCommand == MotionCommand.Invalid)
                {
                    PhysicsObj.DoMotion((uint)MotionCommand.Ready, mvp);
                    PhysicsObj.DoMotion((uint)rawState.ForwardCommand, mvp);
                }
                // press alternate key
                else if (prevState.ForwardCommand != rawState.ForwardCommand)
                {
                    PhysicsObj.DoMotion((uint)rawState.ForwardCommand, mvp);
                }
            }
            else if (prevState.ForwardCommand != MotionCommand.Invalid)
            {
                // release key
                PhysicsObj.StopMotion((uint)prevState.ForwardCommand, mvp, true);
            }

            // StrafeCommand
            if (rawState.SidestepCommand != MotionCommand.Invalid)
            {
                // press new key
                if (prevState.SidestepCommand == MotionCommand.Invalid)
                {
                    PhysicsObj.DoMotion((uint)rawState.SidestepCommand, mvp);
                }
                // press alternate key
                else if (prevState.SidestepCommand != rawState.SidestepCommand)
                {
                    PhysicsObj.DoMotion((uint)rawState.SidestepCommand, mvp);
                }
            }
            else if (prevState.SidestepCommand != MotionCommand.Invalid)
            {
                // release key
                PhysicsObj.StopMotion((uint)prevState.SidestepCommand, mvp, true);
            }

            // TurnCommand
            if (rawState.TurnCommand != MotionCommand.Invalid)
            {
                // press new key
                if (prevState.TurnCommand == MotionCommand.Invalid)
                {
                    PhysicsObj.DoMotion((uint)rawState.TurnCommand, mvp);
                }
                // press alternate key
                else if (prevState.TurnCommand != rawState.TurnCommand)
                {
                    PhysicsObj.DoMotion((uint)rawState.TurnCommand, mvp);
                }
            }
            else if (prevState.TurnCommand != MotionCommand.Invalid)
            {
                // release key
                PhysicsObj.StopMotion((uint)prevState.TurnCommand, mvp, true);
            }
        }

        public void OnMoveToState_ServerMethod(MoveToState moveToState)
        {
            var minterp = PhysicsObj.get_minterp();
            minterp.RawState.SetState(moveToState.RawMotionState);

            if (moveToState.StandingLongJump)
            {
                minterp.RawState.ForwardCommand = (uint)MotionCommand.Ready;
                minterp.RawState.SideStepCommand = 0;
            }

            var allowJump = minterp.motion_allows_jump(minterp.InterpretedState.ForwardCommand) == WeenieError.None;

            //PhysicsObj.cancel_moveto();

            minterp.apply_raw_movement(true, allowJump);
        }

        public bool InUpdate;

        public override bool UpdateObjectPhysics()
        {
            try
            {
                stopwatch.Restart();

                bool landblockUpdate = false;

                InUpdate = true;

                // update position through physics engine
                if (RequestedLocation != null)
                {
                    landblockUpdate = UpdatePlayerPosition(RequestedLocation, false, RequestedLocationContact);
                    RequestedLocation = null;
                }

                if (positionRelayPending)
                    RelayHeldPosition();

                if (FastTick && DateTime.UtcNow >= nextSilentClientCheck)
                    ReturnCopyOfSilentClient();

                MovementFlagTick();

                if (FastTick && PhysicsObj.IsMovingOrAnimating || PhysicsObj.Velocity != Vector3.Zero)
                {
                    UpdatePlayerPhysics();

                    if (MoveToParams?.Callback != null && !PhysicsObj.IsMovingOrAnimating)
                        HandleMoveToCallback();
                }

                InUpdate = false;

                return landblockUpdate;
            }
            finally
            {
                var elapsedSeconds = stopwatch.Elapsed.TotalSeconds;
                ServerPerformanceMonitor.AddToCumulativeEvent(ServerPerformanceMonitor.CumulativeEventHistoryType.Player_Tick_UpdateObjectPhysics, elapsedSeconds);
                if (elapsedSeconds >= 1) // Yea, that ain't good....
                    log.Warn($"[PERFORMANCE][PHYSICS] {Guid}:{Name} took {(elapsedSeconds * 1000):N1} ms to process UpdateObjectPhysics() at loc: {Location}");
                else if (elapsedSeconds >= 0.010)
                    log.DebugFormat("[PERFORMANCE][PHYSICS] {0}:{1} took {2:N1} ms to process UpdateObjectPhysics() at loc: {3}", Guid, Name, (elapsedSeconds * 1000), Location);
            }
        }

        public void UpdatePlayerPhysics()
        {
            if (DebugPlayerMoveToStatePhysics)
                Console.WriteLine($"{Name}.UpdatePlayerPhysics({PhysicsObj.PartArray.Sequence.CurrAnim.Value.Anim.ID:X8})");

            //Console.WriteLine($"{PhysicsObj.Position.Frame.Origin}");
            //Console.WriteLine($"{PhysicsObj.Position.Frame.get_heading()}");

            PhysicsObj.update_object();

            // sync ace position?
            Location.Rotation = PhysicsObj.Position.Frame.Orientation;

            if (!FastTick) return;

            // ensure PKLogout position is synced up for other players
            if (PKLogout)
            {
                EnqueueBroadcast(new GameMessageUpdateMotion(this, new Motion(MotionStance.NonCombat, MotionCommand.Ready)));
                PhysicsObj.StopCompletely(true);

                if (!PhysicsObj.IsMovingOrAnimating)
                {
                    SyncLocation();
                    EnqueueBroadcast(new GameMessageUpdatePosition(this));
                }
            }

            // this fixes some differences between client movement (DoMotion/StopMotion) and server movement (apply_raw_movement)
            //
            // scenario: start casting a self-spell, and then immediately start holding the run forward key during the windup
            // on client: player will start running forward after the cast has completed
            // on server: player will stand still

            // this block of code can improve the sync between these 2 methods,
            // however there are some bugs that originate in acclient that cannot be resolved on the server
            // for example, equip a wand, and then start running forward in non-combat mode. switch to magic combat mode, and then release forward during the stance swap
            // the client will never send a 'client released forward' MoveToState in this scenario unfortunately.
            // because of this, it's better to have the 'client blip forward' bug without it, than to have the client invisibly running forward on the server.
            // commenting out this block because of this...

            /*if (!PhysicsObj.IsMovingOrAnimating && LastMoveToState != null)
            {
                // apply latest MoveToState, if applicable
                //if ((LastMoveToState.RawMotionState.Flags & (RawMotionFlags.ForwardCommand | RawMotionFlags.SideStepCommand | RawMotionFlags.TurnCommand)) != 0)
                if ((LastMoveToState.RawMotionState.Flags & RawMotionFlags.ForwardCommand) != 0 && LastMoveToState.RawMotionState.ForwardHoldKey == HoldKey.Invalid)
                {
                    if (DebugPlayerMoveToStatePhysics)
                        Console.WriteLine("Re-applying movement: " + LastMoveToState.RawMotionState.Flags);

                    OnMoveToState(LastMoveToState);

                    // re-broadcast MoveToState to other clients only
                    EnqueueBroadcast(false, new GameMessageUpdateMotion(this, CurrentMovementData));
                }
                LastMoveToState = null;
            }*/

            if (MagicState.IsCasting && MagicState.PendingTurnRelease)
                CheckTurn();
        }

        /// <summary>
        /// The maximum rate UpdatePosition packets from MoveToState will be broadcast for each player
        /// AutonomousPosition still always broadcasts UpdatePosition
        ///  
        /// The default value (1 second) was estimated from this retail video:
        /// https://youtu.be/o5lp7hWhtWQ?t=112
        /// 
        /// If you wish for players to glitch around less during powerslides, lower this value
        /// </summary>
        public static TimeSpan MoveToState_UpdatePosition_Threshold = TimeSpan.FromSeconds(1);

        /// <summary>
        /// JawnTide: the limit above as a setting (position_relay_seconds, default 1 second)
        /// </summary>
        private static TimeSpan GetPositionRelayInterval()
        {
            var seconds = PropertyManager.GetDouble("position_relay_seconds", MoveToState_UpdatePosition_Threshold.TotalSeconds).Item;

            if (double.IsNaN(seconds) || seconds < 0.05)
                seconds = 0.05;
            else if (seconds > 5.0)
                seconds = 5.0;

            return TimeSpan.FromSeconds(seconds);
        }

        /// <summary>
        /// JawnTide: a position from the client was held back by the limit above and nothing newer has been passed on since
        /// </summary>
        private bool positionRelayPending;

        /// <summary>
        /// JawnTide (position_relay_stop): once the limit allows, passes on the latest position of a player whose last
        /// position was held back. Without this, other players are never sent the spot where someone stopped
        /// if they stopped within the limit of their last update.
        /// </summary>
        private void RelayHeldPosition()
        {
            if (DateTime.UtcNow - LastUpdatePosition < GetPositionRelayInterval())
                return;

            positionRelayPending = false;

            if (!PropertyManager.GetBool("position_relay_stop").Item || Teleporting || PKLogout)
                return;

            // only for a player on the ground: other clients ignore a position in the air
            if (IsJumping || !LastContact)
                return;

            // only for a player who has stopped. For one still moving the held position is already behind them,
            // and their next position report corrects other players anyway
            var rawState = CurrentMoveToState?.RawMotionState;

            if (rawState == null || (rawState.Flags & (RawMotionFlags.ForwardCommand | RawMotionFlags.SideStepCommand)) != 0)
                return;

            SendUpdatePosition();
        }

        /// <summary>
        /// Used by physics engine to actually update a player position
        /// Automatically notifies clients of updated position
        /// </summary>
        /// <param name="newPosition">The new position being requested, before verification through physics engine</param>
        /// <param name="clientContact">JawnTide: the on-ground flag the client sent with this position, if it came from the client with one</param>
        /// <returns>TRUE if object moves to a different landblock</returns>
        public bool UpdatePlayerPosition(ACE.Entity.Position newPosition, bool forceUpdate = false, bool? clientContact = null)
        {
            //Console.WriteLine($"{Name}.UpdatePlayerPhysics({newPosition}, {forceUpdate}, {Teleporting})");
            bool verifyContact = false;

            // possible bug: while teleporting, client can still send AutoPos packets from old landblock
            if (Teleporting && !forceUpdate) return false;

            // JawnTide instancing: positions from the client never carry a copy, they're always in the copy we're in.
            // Teleport (forceUpdate) passes the destination copy itself.
            if (!forceUpdate && Location != null)
                newPosition.Variation = Location.Variation;

            // pre-validate movement
            if (!ValidateMovement(newPosition))
            {
                log.Error($"{Name}.UpdatePlayerPosition() - movement pre-validation failed from {Location} to {newPosition}");
                return false;
            }

            // JawnTide (hop_guard): a position this character could not have reached by moving is refused here, before
            // anything takes it, and the client is sent back to where the server has it
            if (!forceUpdate && !Teleporting && HopGuardRefuses(newPosition, clientContact))
                return false;

            // JawnTide jump sync measuring: the first on-ground position the client reports after a jump is its landing.
            // Note where the server's own simulation has the player before this position replaces it
            var jumpSyncLanding = jumpSyncTracking && !forceUpdate && clientContact == true && PhysicsObj != null;
            var jumpSyncServerPosition = jumpSyncLanding ? PhysicsObj.Position.ACEPosition() : null;

            try
            {
                if (!forceUpdate) // This is needed beacuse this function might be called recursively
                    stopwatch.Restart();

                var success = true;

                if (PhysicsObj != null)
                {
                    var distSq = Location.SquaredDistanceTo(newPosition);

                    if (distSq > PhysicsGlobals.EpsilonSq)
                    {
                        /*var p = new Physics.Common.Position(newPosition);
                        var dist = PhysicsObj.Position.Distance(p);
                        Console.WriteLine($"Dist: {dist}");*/

                        if (newPosition.Landblock == 0x18A && Location.Landblock != 0x18A)
                            log.Info($"{Name} is getting swanky");

                        if (!Teleporting)
                        {
                            var blockDist = PhysicsObj.GetBlockDist(Location.Cell, newPosition.Cell);

                            // verify movement
                            if (distSq > MaxSpeedSq && blockDist > 1)
                            {
                                //Session.Network.EnqueueSend(new GameMessageSystemChat("Movement error", ChatMessageType.Broadcast));
                                log.Warn($"MOVEMENT SPEED: {Name} trying to move from {Location} to {newPosition}, speed: {Math.Sqrt(distSq)}");
                                return false;
                            }

                            // verify z-pos
                            if (blockDist == 0 && LastGroundPos != null && newPosition.PositionZ - LastGroundPos.PositionZ > 10 && DateTime.UtcNow - LastJumpTime > TimeSpan.FromSeconds(1) && GetCreatureSkill(Skill.Jump).Current < 1000)
                                verifyContact = true;                            
                        }

                        var curCell = LScape.get_landcell(newPosition.Cell, newPosition.Variation);
                        if (curCell != null)
                        {
                            //if (PhysicsObj.CurCell == null || curCell.ID != PhysicsObj.CurCell.ID)
                                //PhysicsObj.change_cell_server(curCell);

                            // JawnTide (position_resync): this position passed the checks above against the last position we accepted,
                            // but the server's own copy of the player is more than a landblock away from it.
                            // Refusing it would mean refusing every position from here on, so move the copy to the client instead
                            var farResync = !Teleporting && PhysicsObj.CurCell != null && PhysicsObj.GetBlockDist(PhysicsObj.Position.ObjCellID, newPosition.Cell) > 1
                                && PropertyManager.GetBool("position_resync").Item;

                            string farResyncFrom = null;

                            if (farResync)
                            {
                                farResyncFrom = PhysicsObj.Position.ACEPosition().ToLOCString();

                                // whatever took the copy there is over
                                if (IsPlayerMovingTo2)
                                    StopExistingMoveToChains2();

                                PhysicsObj.set_velocity(Vector3.Zero, false);
                            }

                            PhysicsObj.ResyncFarRequest = farResync;

                            PhysicsObj.set_request_pos(newPosition.Pos, newPosition.Rotation, curCell, Location.LandblockId.Raw);
                            if (FastTick)
                                success = PhysicsObj.update_object_server_new();
                            else
                                success = PhysicsObj.update_object_server();

                            PhysicsObj.ResyncFarRequest = false;

                            if (farResync && success)
                                log.Warn($"[RESYNC] {Name}: the server's copy was at {farResyncFrom}, the client reported {newPosition.ToLOCString()}. Moved the server's copy to the client");

                            if (PhysicsObj.CurCell == null && curCell.ID >> 16 != 0x18A)
                            {
                                PhysicsObj.CurCell = curCell;
                            }

                            if (verifyContact && IsJumping)
                            {
                                var blockDist = PhysicsObj.GetBlockDist(newPosition.Cell, LastGroundPos.Cell);

                                if (blockDist <= 1)
                                {
                                    log.Warn($"z-pos hacking detected for {Name}, lastGroundPos: {LastGroundPos.ToLOCString()} - requestPos: {newPosition.ToLOCString()}");
                                    Location = new ACE.Entity.Position(LastGroundPos).WithVariation(Location.Variation);
                                    Sequences.GetNextSequence(SequenceType.ObjectForcePosition);
                                    SendUpdatePosition();
                                    return false;
                                }
                            }

                            CheckMonsters();
                        }
                    }
                    else
                        PhysicsObj.Position.Frame.Orientation = newPosition.Rotation;

                    if (PropertyManager.GetBool("enforce_player_movement").Item && !Teleporting && !IsAdmin)
                    {
                        if ((DateTime.UtcNow - MovementEnforcementTimer).TotalSeconds > 60)
                            MovementEnforcementTimer = DateTime.UtcNow;

                        // Check for illegal player movements.
                        var loggingHasPerformedActionsSinceLastMovementUpdate = HasPerformedActionsSinceLastMovementUpdate;
                        var loggingPrevMaxMovementSpeed = PrevMovementUpdateMaxSpeed;
                        var loggingInertia = false;

                        float deltaTime = (float)(DateTime.UtcNow - LastPlayerMovementCheckTime).TotalSeconds;
                        LastPlayerMovementCheckTime = DateTime.UtcNow;

                        var dist = Location.DistanceTo(newPosition);
                        float velocity = PhysicsObj.CachedVelocity.Length();
                        float currentMaxSpeed;
                        float timeSinceLastAction;
                        bool isMovingOrAnimating;

                        if (HasAnyMovement())
                            LastPlayerInitiatedActionTime = DateTime.UtcNow;

                        timeSinceLastAction = (float)(DateTime.UtcNow - LastPlayerInitiatedActionTime).TotalSeconds;
                        if (timeSinceLastAction > 3.0f) // Give it a few seconds to resolve any inertia.
                            isMovingOrAnimating = false;
                        else
                            isMovingOrAnimating = true;

                        if (dist > PhysicsGlobals.EPSILON)
                        {
                            if (FastTick)
                            {
                                var runRate = GetRunRate();
                                currentMaxSpeed = (1.8f * runRate * deltaTime * (1.0f + velocity / 8.0f)) + 5.0f;
                                if (runRate < 1.9f && PhysicsObj.CachedVelocity.Z < -20.0f) // Very slow characters can still fall pretty quickly.
                                    currentMaxSpeed *= 2.5f;
                            }
                            else
                            {
                                currentMaxSpeed = (5.5f * GetRunRate() * deltaTime * (1.0f + velocity / 5.0f)) + 2.0f;

                                if (HasPerformedActionsSinceLastMovementUpdate)
                                    currentMaxSpeed *= 1.8f;
                            }

                            if (!isMovingOrAnimating)
                                currentMaxSpeed = 0.0f;
                            else if (currentMaxSpeed < PrevMovementUpdateMaxSpeed && PrevMovementUpdateMaxSpeed > 25.0f)
                            {
                                // We were going really fast and now we are slowing down but we might still have some inertia.
                                loggingInertia = true;
                                currentMaxSpeed = PrevMovementUpdateMaxSpeed * 0.5f;
                            }
                            PrevMovementUpdateMaxSpeed = currentMaxSpeed;

                            if (dist > currentMaxSpeed)
                            {
                                if (MovementEnforcementCounter < 11)
                                {
                                    if (MovementEnforcementCounter == 0 && currentMaxSpeed != 0 && dist < currentMaxSpeed * 1.5)
                                    {
                                        // Slight invalid movement detected but the player has otherwise been behaving, assume it was just a lag spike or client stutter.
                                        MovementEnforcementCounter++;
                                    }
                                    else
                                    {
                                        MovementEnforcementCounter++;
                                        if (MovementEnforcementCounter < 5)
                                        {
                                            Location = new ACE.Entity.Position(SnapPos);

                                            Session.Network.EnqueueSend(new GameMessageSystemChat("Invalid movement detected. Rolling back to last known good location.", ChatMessageType.Help));
                                            log.Warn($"{Name} - INVALID MOVEMENT DETECTED - Speed: {dist.ToString("0.00")}/{currentMaxSpeed.ToString("0.00")} PrevMaxSpeed: {loggingPrevMaxMovementSpeed.ToString("0.00")}({loggingInertia}) FastTick: {FastTick} TimeSpam: {deltaTime.ToString("0.00")} Velocity: {velocity.ToString("0.00")} timeSinceLastAction: {timeSinceLastAction.ToString("0.00")} isMovingOrAnimating: {isMovingOrAnimating} actionsSinceLastMovementUpdate: {loggingHasPerformedActionsSinceLastMovementUpdate}");
                                        }
                                        else
                                        {
                                            Location = PhysicsObj.Position.ACEPosition(); // If we're over 5 strikes assume the SnapPos is compromised, force current physics location instead.

                                            Session.Network.EnqueueSend(new GameMessageSystemChat("Invalid movement detected. Force moving to server location.", ChatMessageType.Help));
                                            log.Warn($"{Name} - INVALID MOVEMENT DETECTED - ATTEMPTING PHYSICS LOCATION - Speed: {dist.ToString("0.00")}/{currentMaxSpeed.ToString("0.00")} PrevMaxSpeed: {loggingPrevMaxMovementSpeed.ToString("0.00")}({loggingInertia}) FastTick: {FastTick} TimeSpam: {deltaTime.ToString("0.00")} Velocity: {velocity.ToString("0.00")} timeSinceLastAction: {timeSinceLastAction.ToString("0.00")} isMovingOrAnimating: {isMovingOrAnimating} actionsSinceLastMovementUpdate: {loggingHasPerformedActionsSinceLastMovementUpdate}");
                                        }
                                        //Session.Network.EnqueueSend(new GameMessageSystemChat($"Speed: {dist.ToString("0.00")}/{currentMaxSpeed.ToString("0.00")} PrevMaxSpeed: {loggingPrevMaxMovementSpeed.ToString("0.00")}({loggingInertia}) FastTick: {FastTick} TimeSpam: {deltaTime.ToString("0.00")} Velocity: {velocity.ToString("0.00")} timeSinceLastAction: {timeSinceLastAction.ToString("0.00")} isMovingOrAnimating: {isMovingOrAnimating} actionsSinceLastMovementUpdate: {loggingHasPerformedActionsSinceLastMovementUpdate}", ChatMessageType.Help));

                                        Sequences.GetNextSequence(SequenceType.ObjectForcePosition);
                                        SendUpdatePosition();
                                        return false;
                                    }
                                }
                                else
                                {
                                    // Kick players when they get to 10 enforcements in a minute.
                                    Session.Terminate(SessionTerminationReason.AbnormalSequenceReceived, new GameMessageBootAccount(" because the server and the client do not agree on your current location."));
                                    return false;
                                }
                            }
                            //else
                            //    Session.Network.EnqueueSend(new GameMessageSystemChat($"Speed: {dist.ToString("0.00")}/{currentMaxSpeed.ToString("0.00")} PrevMaxSpeed: {loggingPrevMaxMovementSpeed.ToString("0.00")}({loggingInertia}) FastTick: {FastTick} TimeSpam: {deltaTime.ToString("0.00")} Velocity: {velocity.ToString("0.00")} timeSinceLastAction: {timeSinceLastAction.ToString("0.00")} isMovingOrAnimating: {isMovingOrAnimating} actionsSinceLastMovementUpdate: {loggingHasPerformedActionsSinceLastMovementUpdate}", ChatMessageType.Broadcast));
                        }
                        //else
                        //    Session.Network.EnqueueSend(new GameMessageSystemChat($"Speed: {dist.ToString("0.00")}/0.00 PrevMaxSpeed: {loggingPrevMaxMovementSpeed.ToString("0.00")}({loggingInertia}) FastTick: {FastTick} TimeSpam: {deltaTime.ToString("0.00")} Velocity: {velocity.ToString("0.00")} timeSinceLastAction: {timeSinceLastAction.ToString("0.00")} isMovingOrAnimating: {isMovingOrAnimating} actionsSinceLastMovementUpdate: {loggingHasPerformedActionsSinceLastMovementUpdate}", ChatMessageType.Broadcast));

                        if (HasPerformedActionsSinceLastMovementUpdate && !IsJumping)
                            HasPerformedActionsSinceLastMovementUpdate = false; // Delay disabling this until we're done with the jump.

                        if (!IsJumping && PhysicsObj.TransientState.HasFlag(TransientStateFlags.OnWalkable))
                            SnapPos = Location;
                    }
                }
            
                // double update path: landblock physics update -> updateplayerphysics() -> update_object_server() -> Teleport() -> updateplayerphysics() -> return to end of original branch
                if (Teleporting && !forceUpdate) return true;

                if (!success) return false;

                var landblockUpdate = Location.Cell >> 16 != newPosition.Cell >> 16 || Location.Variation != newPosition.Variation;

                // JawnTide: log-only note for staff when this position is further than this character can travel (cheat_flag_log)
                CheckPositionFlag(newPosition, !forceUpdate && !Teleporting);

                Location = newPosition;

                if (RecordCast.Enabled)
                    RecordCast.Log($"CurPos: {Location.ToLOCString()}");

                // JawnTide: a position that came from the client can be passed on with the client's own on-ground flag.
                // Other clients ignore a position update that is not flagged on-ground
                bool? grounded = null;

                if (clientContact.HasValue && !forceUpdate && PropertyManager.GetBool("position_use_client_contact").Item)
                    grounded = clientContact;

                var passedOn = RequestedLocationBroadcast || DateTime.UtcNow - LastUpdatePosition >= GetPositionRelayInterval();

                if (passedOn)
                {
                    SendUpdatePosition(false, grounded);

                    positionRelayPending = false;
                }
                else
                {
                    Session.Network.EnqueueSend(new GameMessageUpdatePosition(this, false, grounded));

                    // held back by the limit; see RelayHeldPosition
                    positionRelayPending = !forceUpdate && clientContact.HasValue;
                }

                if (jumpSyncLanding)
                {
                    // has the server's own simulation landed yet? Without the setting above, this is the flag other clients get
                    var serverLanded = PhysicsObj.TransientState.HasFlag(TransientStateFlags.OnWalkable);

                    LogJumpSync(jumpSyncServerPosition, serverLanded, passedOn, grounded ?? serverLanded);
                }

                if (!InUpdate)
                    LandblockManager.RelocateObjectForPhysics(this, true);

                return landblockUpdate;
            }
            finally
            {
                if (!forceUpdate) // This is needed beacuse this function might be called recursively
                {
                    var elapsedSeconds = stopwatch.Elapsed.TotalSeconds;
                    ServerPerformanceMonitor.AddToCumulativeEvent(ServerPerformanceMonitor.CumulativeEventHistoryType.Player_Tick_UpdateObjectPhysics, elapsedSeconds);
                    if (elapsedSeconds >= 0.100) // Yea, that ain't good....
                        log.Warn($"[PERFORMANCE][PHYSICS] {Guid}:{Name} took {(elapsedSeconds * 1000):N1} ms to process UpdatePlayerPosition() at loc: {Location}");
                    else if (elapsedSeconds >= 0.010)
                        log.DebugFormat("[PERFORMANCE][PHYSICS] {0}:{1} took {2:N1} ms to process UpdatePlayerPosition() at loc: {3}", Guid, Name, (elapsedSeconds * 1000), Location);
                }
            }
        }

        /// <summary>
        /// JawnTide: when the client last sent a position (with a position report or a key press)
        /// </summary>
        private DateTime lastClientPositionTime = DateTime.UtcNow;

        private DateTime nextSilentClientCheck = DateTime.UtcNow;

        /// <summary>
        /// How far the server's own (physics) copy of the player is from the last position the client reported, squared
        /// </summary>
        private float GetServerCopyOffsetSquared()
        {
            var copy = PhysicsObj.Position;

            return GetOffsetSquared(copy.ObjCellID, copy.Frame.Origin, Location.Cell, Location.Pos);
        }

        /// <summary>
        /// Squared distance between two positions given as cell + position inside the landblock (a landblock is 192 m wide)
        /// </summary>
        private static float GetOffsetSquared(uint cellA, Vector3 posA, uint cellB, Vector3 posB)
        {
            var dx = posA.X - posB.X;
            var dy = posA.Y - posB.Y;
            var dz = posA.Z - posB.Z;

            var blockA = cellA >> 16;
            var blockB = cellB >> 16;

            if (blockA != blockB)
            {
                dx += ((int)(blockA >> 8) - (int)(blockB >> 8)) * 192.0f;
                dy += ((int)(blockA & 0xFF) - (int)(blockB & 0xFF)) * 192.0f;
            }

            return dx * dx + dy * dy + dz * dz;
        }

        /// <summary>
        /// JawnTide (pk_silent_return_seconds): for a PK the server moves its own copy of the player between the client's
        /// position reports, from the keys it believes are held or a move-to it started. A client that is really moving
        /// reports about once a second. If it has been silent for the set time and the server's copy has moved away from
        /// the last reported position, the server is moving it alone (a key release the client never sent, or a chase the
        /// client gave up on). Put the copy back where the client is, stop it, and tell other players.
        /// </summary>
        private void ReturnCopyOfSilentClient()
        {
            // looked at twice a second, not every tick
            nextSilentClientCheck = DateTime.UtcNow.AddSeconds(0.5);

            var silentFor = (DateTime.UtcNow - lastClientPositionTime).TotalSeconds;

            if (silentFor < 2.0)
                return;

            var limit = PropertyManager.GetDouble("pk_silent_return_seconds").Item;

            if (limit <= 0.0 || silentFor < Math.Max(limit, 2.0))
                return;

            if (Teleporting || PKLogout || IsLoggingOut || IsDead || Location == null || PhysicsObj == null || PhysicsObj.CurCell == null || CurrentLandblock == null)
                return;

            // a cast in progress is left alone (the caster stands still, and stopping the copy would cut the cast's motions)
            if (MagicState != null && MagicState.IsCasting)
                return;

            var offsetSq = GetServerCopyOffsetSquared();

            // within 3 metres is not worth touching
            if (offsetSq < 9.0f)
                return;

            // not again until the client has had the same time to report
            nextSilentClientCheck = DateTime.UtcNow.AddSeconds(Math.Max(limit, 2.0));

            log.Warn($"[RESYNC] {Name}: no position from the client for {silentFor:0.0} s and the server's copy had moved {Math.Sqrt(offsetSq):0.0} m on its own, to {PhysicsObj.Position.ACEPosition().ToLOCString()}. Put back at {Location.ToLOCString()}");

            // stop what is moving the copy: a move-to (its pending action fails, as when another action replaces it),
            // and the keys the server believes are held
            if (IsPlayerMovingTo2)
                StopExistingMoveToChains2();

            if (MoveToParams != null)
                CheckMoveToParams();

            PhysicsObj.MovementManager?.MotionInterpreter?.StopCompletely();
            PhysicsObj.set_velocity(Vector3.Zero, false);

            CurrentMotionState.SetForwardCommand(MotionCommand.Ready);
            CurrentMotionState.SetTurnCommand(MotionCommand.Invalid);
            CurrentMotionState.SetSidestepCommand(MotionCommand.Invalid);

            // back to where the client is
            PhysicsObj.set_current_pos(Location.PhysPosition());

            // other players were told the same keys are held, so their copies ran off too: no keys held, and the real position
            var movementData = new MovementData(this);
            movementData.IsAutonomous = true;
            movementData.MovementType = MovementType.Invalid;
            movementData.Invalid = new MovementInvalid(movementData);
            EnqueueBroadcast(false, new GameMessageUpdateMotion(this, movementData));

            // what other players were last told about this player's movement (so a later run speed change does not resend the old keys)
            CurrentMovementData = movementData;

            SendUpdatePosition(false, LastContact);
        }

        /// <summary>
        /// JawnTide jump sync measuring (jump_sync_log): one line per jump, written when the client reports its landing.
        /// start = how far the server's estimate was from the client at take-off, landing = the same at landing
        /// </summary>
        private void LogJumpSync(ACE.Entity.Position serverPosition, bool serverLanded, bool passedOn, bool passedOnGrounded)
        {
            jumpSyncTracking = false;

            var airTime = (DateTime.UtcNow - LastJumpTime).TotalSeconds;

            // a landing that comes long after the jump isn't that jump's landing (teleport, death, ...)
            if (airTime > 15.0 || serverPosition == null)
                return;

            var landingDistance = serverPosition.DistanceTo(Location);

            log.Info($"[JUMPSYNC] name=\"{Name}\" startDist={jumpSyncStartDistance:0.00} startAlong={jumpSyncStartAlong:0.00} startDeg={jumpSyncStartDegrees:0.0} air={airTime:0.00} landDist={landingDistance:0.00}"
                + $" serverLanded={(serverLanded ? 1 : 0)} passedOn={(passedOn ? 1 : 0)} passedOnGrounded={(passedOnGrounded ? 1 : 0)} clientStart={(jumpSyncUsedClientStart ? 1 : 0)} pk={(FastTick ? 1 : 0)}");
        }

        public bool HasAnyMovement()
        {
            if (FastTick)
            {
                if (PhysicsObj.IsMovingOrAnimating || IsMoving || IsPlayerMovingTo || IsPlayerMovingTo2)
                    return true;
            }
            else
            {
                var isWaitingForNextUseTime = DateTime.UtcNow < NextUseTime;
                var isPlayerInitiatedMovement = (CurrentMoveToState.RawMotionState.Flags & (RawMotionFlags.ForwardCommand | RawMotionFlags.SideStepCommand | RawMotionFlags.TurnCommand)) != 0;

                if (isPlayerInitiatedMovement || HasPerformedActionsSinceLastMovementUpdate || IsJumping || PhysicsObj.IsMovingOrAnimating || IsMoving || IsPlayerMovingTo || IsPlayerMovingTo2 || isWaitingForNextUseTime)
                    return true;
            }
            return false;
        }


        private static HashSet<uint> buggedCells = new HashSet<uint>()
        {
            0xD6990112,
            0xD599012C
        };

        public bool ValidateMovement(ACE.Entity.Position newPosition)
        {
            if (CurrentLandblock == null)
                return false;

            if (!Teleporting && Location.Landblock != newPosition.Cell >> 16)
            {
                if ((Location.Cell & 0xFFFF) >= 0x100 && (newPosition.Cell & 0xFFFF) >= 0x100)
                {
                    if (!buggedCells.Contains(Location.Cell) || !buggedCells.Contains(newPosition.Cell))
                        return false;
                }

                if (CurrentLandblock.IsDungeon)
                {
                    var destBlock = LScape.get_landblock(newPosition.Cell, newPosition.Variation);
                    if (destBlock != null && destBlock.IsDungeon)
                        return false;
                }
            }
            return true;
        }


        public bool SyncLocationWithPhysics()
        {
            if (PhysicsObj.CurCell == null)
            {
                Console.WriteLine($"{Name}.SyncLocationWithPhysics(): CurCell is null!");
                return false;
            }

            var blockcell = PhysicsObj.Position.ObjCellID;
            var pos = PhysicsObj.Position.Frame.Origin;
            var rotate = PhysicsObj.Position.Frame.Orientation;

            var landblockUpdate = blockcell << 16 != CurrentLandblock.Id.Landblock || PhysicsObj.Position.Variation != CurrentLandblock.VariationId;

            Location = new ACE.Entity.Position(blockcell, pos, rotate).WithVariation(PhysicsObj.Position.Variation);

            return landblockUpdate;
        }

        private bool gagNoticeSent = false;
        private bool globalChatGagNoticeSent = false;

        public void GagsTick()
        {
            if (IsGagged)
            {
                if (!gagNoticeSent)
                {
                    SendGagNotice();
                    gagNoticeSent = true;
                }

                if(IsGlobalChatGagged && !globalChatGagNoticeSent)
                {
                    SendGlobalChatGagNotice();
                    globalChatGagNoticeSent = true;
                }

                // check for gag expiration, if expired, remove gag.
                GagDuration -= CachedHeartbeatInterval;

                if (GagDuration <= 0)
                {
                    IsGagged = false;
                    GagTimestamp = 0;
                    GagDuration = 0;
                    SaveBiotaToDatabase();
                    SendUngagNotice();
                    gagNoticeSent = false;
                }
            }
        }

        public void TownControlTick()
        {
            try
            {
                if (CurrentLandblock == null)
                    return;

                if (TownControlInstances.IsInActiveConflictArea(this.Location))
                {
                    var townId = TownControlLandblocks.GetTownIdByLandblockId(this.Location.Landblock);

                    if (townId.HasValue)
                    {
                        //Console.WriteLine($"{inLandblock}");
                        var town = TownControl.GetTownById(townId.Value);                        
                        if (town == null || !town.IsInConflict)
                            return;

                        //Check that an active event exists and isn't past its expiration
                        var latestEvent = TownControl.GetLatestTownControlEventByTownId(townId.HasValue ? townId.Value : 0);
                        if (latestEvent != null)
                        {
                            var tcEventDurationExpiredTime = latestEvent.EventStartDateTime.Value.AddSeconds(town.ConflictLength);
                            if (DateTime.UtcNow > tcEventDurationExpiredTime)
                                return;
                        }

                        bool shouldDropTrophy = true;
                        bool isTrophyTimerPast = false;
                        string trophyValidationMsg = "";

                        var isDefender = false;
                        var thisPlayerAllegiance = AllegianceManager.GetAllegiance(this);
                        if (thisPlayerAllegiance != null)
                        {
                            if (thisPlayerAllegiance.MonarchId == town.CurrentOwnerID)
                                isDefender = true;
                        }

                        //Don't award trophies to characters under the minimum level
                        if (this.Level < PropertyManager.GetLong("town_control_reward_level_minimum").Item)
                            shouldDropTrophy = false;

                        //Don't award trophies to characters who are not PK
                        if (PlayerKillerStatus != PlayerKillerStatus.PK)
                            shouldDropTrophy = false;

                        //Don't award trophies to players who have received one too recently
                        if (TownControlTrophyTimer == null ? false : Time.GetUnixTime() < TownControlTrophyTimer)
                        {
                            shouldDropTrophy = false;
                        }
                        else
                        {
                            isTrophyTimerPast = true;
                        }

                        ////Check if too many players from same clan are in the same landblock
                        //if(shouldDropTrophy)
                        //{
                        //    var zergLimit = PropertyManager.GetLong("town_control_reward_zerg_limit").Item;
                        //    var playersOnLandblock = this.CurrentLandblock?.GetCurrentLandblockPlayers();
                        //    int playersInSameClan = 0;
                        //    if (playersOnLandblock != null && playersOnLandblock.Count > 0)
                        //    {
                        //        var thisPlayerAllegiance = AllegianceManager.GetAllegiance(this);
                        //        if (thisPlayerAllegiance != null)
                        //        {
                        //            if (thisPlayerAllegiance.MonarchId == town.CurrentOwnerID)
                        //                isDefender = true;

                        //            foreach (var player in playersOnLandblock)
                        //            {
                        //                var landblockPlayerAllegiance = AllegianceManager.GetAllegiance(player);

                        //                if (landblockPlayerAllegiance != null)
                        //                {
                        //                    if(thisPlayerAllegiance.MonarchId == landblockPlayerAllegiance.MonarchId)
                        //                    {
                        //                        playersInSameClan++;
                        //                    }
                        //                }
                        //            }
                        //        }
                        //    }

                        //    if (playersInSameClan > zergLimit)
                        //    {
                        //        shouldDropTrophy = false;
                        //        trophyValidationMsg = $"No participation trophy for you! Your clan has exceeded the zerg limit of {zergLimit} players.";
                        //        SetProperty(PropertyFloat.TownControlTrophyTimer, Time.GetFutureUnixTime(isDefender ? PropertyManager.GetLong("town_control_periodic_reward_defender_seconds").Item : PropertyManager.GetLong("town_control_periodic_reward_seconds").Item));
                        //    }
                        //}

                        //If all validation passed, award a trophy and set the timestamp for next trophy award
                        if (shouldDropTrophy)
                        {
                            var tcTrophy = WorldObjectFactory.CreateNewWorldObject(1000002); //PK Trophy
                            this.TryCreateInInventoryWithNetworking(tcTrophy);
                            Session.Network.EnqueueSend(new GameMessageCreateObject(tcTrophy));
                            var msg = new GameMessageSystemChat($"You have received a participation trophy.", ChatMessageType.Broadcast);
                            Session.Network.EnqueueSend(msg);
                            SetProperty(PropertyFloat.TownControlTrophyTimer, Time.GetFutureUnixTime(isDefender ? PropertyManager.GetLong("town_control_periodic_reward_defender_seconds").Item : PropertyManager.GetLong("town_control_periodic_reward_seconds").Item));

                            //If player is a defender, give periodic lum
                            if (isDefender && this.MaximumLuminance != null)
                            {
                                var lumAmount = PropertyManager.GetLong("town_control_reward_defender_lum_amount").Item;
                                this.GrantLuminance(lumAmount, XpType.Quest);                                
                            }
                        }
                        else if(!String.IsNullOrEmpty(trophyValidationMsg) && isTrophyTimerPast)
                        {
                            Session.Network.EnqueueSend(new GameMessageSystemChat(trophyValidationMsg, ChatMessageType.Broadcast));
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                log.ErrorFormat("Exception in Player_Tick.TownControlTick. ex: {0}", ex);
            }
        }

        /// <summary>
        /// Prepare new action to run on this player
        /// </summary>
        public override void EnqueueAction(IAction action)
        {
            actionQueue.EnqueueAction(action);
        }

        /// <summary>
        /// Called every ~5 secs for equipped mana consuming items
        /// </summary>
        public void ManaConsumersTick()
        {
            if (!EquippedObjectsLoaded) return;

            foreach (var item in EquippedObjects.Values)
            {
                if (!item.IsAffecting)
                    continue;

                if (item.ItemCurMana == null || item.ItemMaxMana == null || item.ManaRate == null)
                    continue;

                var burnRate = -item.ManaRate.Value;

                if (LumAugItemManaUsage != 0)
                    burnRate *= GetNegativeRatingMod(LumAugItemManaUsage * 5);

                item.ItemManaRateAccumulator += (float)(burnRate * CachedHeartbeatInterval);

                if (item.ItemManaRateAccumulator < 1)
                    continue;

                var manaToBurn = (int)Math.Floor(item.ItemManaRateAccumulator);

                if (manaToBurn > item.ItemCurMana)
                    manaToBurn = item.ItemCurMana.Value;

                item.ItemCurMana -= manaToBurn;

                item.ItemManaRateAccumulator -= manaToBurn;

                if (item.ItemCurMana > 0)
                    CheckLowMana(item, burnRate);
                else
                    HandleManaDepleted(item);
            }
        }

        private bool CheckLowMana(WorldObject item, double burnRate)
        {
            const int lowManaWarningSeconds = 120;

            var secondsUntilEmpty = item.ItemCurMana / burnRate;

            if (secondsUntilEmpty > lowManaWarningSeconds)
            {
                item.ItemManaDepletionMessage = false;
                return false;
            }
            if (!item.ItemManaDepletionMessage)
            {
                Session.Network.EnqueueSend(new GameMessageSystemChat($"Your {item.Name} is low on Mana.", ChatMessageType.Magic));
                item.ItemManaDepletionMessage = true;
            }
            return true;
        }

        private void HandleManaDepleted(WorldObject item)
        {
            var msg = new GameMessageSystemChat($"Your {item.Name} is out of Mana.", ChatMessageType.Magic);
            var sound = new GameMessageSound(Guid, Sound.ItemManaDepleted);
            Session.Network.EnqueueSend(msg, sound);

            // unsure if these messages / sounds were ever sent in retail,
            // or if it just purged the enchantments invisibly
            // doing a delay here to prevent 'SpellExpired' sounds from overlapping with 'ItemManaDepleted'
            var actionChain = new ActionChain();
            actionChain.AddDelaySeconds(2.0f);
            actionChain.AddAction(this, () =>
            {
                foreach (var spellId in item.Biota.GetKnownSpellsIds(item.BiotaDatabaseLock))
                    RemoveItemSpell(item, (uint)spellId);
            });
            actionChain.EnqueueChain();

            item.OnSpellsDeactivated();
        }

        public override void HandleMotionDone(uint motionID, bool success)
        {
            //Console.WriteLine($"{Name}.HandleMotionDone({(MotionCommand)motionID}, {success})");

            if (!FastTick) return;

            if (FoodState.IsChugging)
                HandleMotionDone_UseConsumable(motionID, success);

            if (MagicState.IsCasting)
                HandleMotionDone_Magic(motionID, success);
        }
    }
}
