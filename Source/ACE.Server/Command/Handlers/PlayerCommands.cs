using System;
using System.Collections.Generic;
using System.Linq;

using log4net;

using ACE.Common;
using ACE.Database;
using ACE.Entity;
using ACE.Entity.Enum;
using ACE.Server.Entity;
using ACE.Server.Entity.Actions;
using ACE.Server.Managers;
using ACE.Server.Network;
using ACE.Server.Network.GameEvent.Events;
using ACE.Server.Network.GameMessages.Messages;
using ACE.Server.WorldObjects;
using ACE.Database.Models.Log;
using System.Text;
using ACE.Server.Entity.TownControl;
using ACE.Entity.Enum.Properties;
using System.Threading;
using ACE.Database.Models.Auth;
using ACE.DatLoader;
using ACE.Server.Network.Enum;

namespace ACE.Server.Command.Handlers
{
    public static class PlayerCommands
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        // pop
        [CommandHandler("pop", AccessLevel.Player, CommandHandlerFlag.None, 0,
            "Show current world population",
            "")]
        public static void HandlePop(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session, 1))
                return;

            CommandHandlerHelper.WriteOutputInfo(session, $"Current world population: {PlayerManager.GetOnlineCount():N0}", ChatMessageType.Broadcast);
        }

        // quest info (uses GDLe formatting to match plugin expectations)
        [CommandHandler("myquests", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Shows your quest log")]
        public static void HandleQuests(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            if (!PropertyManager.GetBool("quest_info_enabled").Item)
            {
                session.Network.EnqueueSend(new GameMessageSystemChat("The command \"myquests\" is not currently enabled on this server.", ChatMessageType.Broadcast));
                return;
            }

            var quests = session.Player.QuestManager.GetQuests();

            if (quests.Count == 0)
            {
                session.Network.EnqueueSend(new GameMessageSystemChat("Quest list is empty.", ChatMessageType.Broadcast));
                return;
            }

            foreach (var playerQuest in quests)
            {
                var text = "";
                var questName = QuestManager.GetQuestName(playerQuest.QuestName);
                var quest = DatabaseManager.World.GetCachedQuest(questName);
                if (quest == null)
                {
                    Console.WriteLine($"Couldn't find quest {playerQuest.QuestName}");
                    continue;
                }

                var minDelta = quest.MinDelta;
                if (QuestManager.CanScaleQuestMinDelta(quest))
                    minDelta = (uint)(quest.MinDelta * PropertyManager.GetDouble("quest_mindelta_rate").Item);

                text += $"{playerQuest.QuestName.ToLower()} - {playerQuest.NumTimesCompleted} solves ({playerQuest.LastTimeCompleted})";
                text += $"\"{quest.Message}\" {quest.MaxSolves} {minDelta}";

                session.Network.EnqueueSend(new GameMessageSystemChat(text, ChatMessageType.Broadcast));
            }
        }

        /// <summary>
        /// For characters/accounts who currently own multiple houses, used to select which house they want to keep
        /// </summary>
        [CommandHandler("house-select", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 1, "For characters/accounts who currently own multiple houses, used to select which house they want to keep")]
        public static void HandleHouseSelect(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            HandleHouseSelect(session, false, parameters);
        }

        public static void HandleHouseSelect(Session session, bool confirmed, params string[] parameters)
        {            
            if (!int.TryParse(parameters[0], out var houseIdx))
                return;

            // ensure current multihouse owner
            if (!session.Player.IsMultiHouseOwner(false))
            {
                log.Warn($"{session.Player.Name} tried to /house-select {houseIdx}, but they are not currently a multi-house owner!");
                return;
            }

            // get house info for this index
            var multihouses = session.Player.GetMultiHouses();

            if (houseIdx < 1 || houseIdx > multihouses.Count)
            {
                session.Network.EnqueueSend(new GameMessageSystemChat($"Please enter a number between 1 and {multihouses.Count}.", ChatMessageType.Broadcast));
                return;
            }

            var keepHouse = multihouses[houseIdx - 1];

            // show confirmation popup
            if (!confirmed)
            {
                var houseType = $"{keepHouse.HouseType}".ToLower();
                var loc = HouseManager.GetCoords(keepHouse.SlumLord.Location);

                var msg = $"Are you sure you want to keep the {houseType} at\n{loc}?";
                if (!session.Player.ConfirmationManager.EnqueueSend(new Confirmation_Custom(session.Player.Guid, () => HandleHouseSelect(session, true, parameters)), msg))
                    session.Player.SendWeenieError(WeenieError.ConfirmationInProgress);
                return;
            }

            // house to keep confirmed, abandon the other houses
            var abandonHouses = new List<House>(multihouses);
            abandonHouses.RemoveAt(houseIdx - 1);

            foreach (var abandonHouse in abandonHouses)
            {
                var house = session.Player.GetHouse(abandonHouse.Guid.Full);

                HouseManager.HandleEviction(house, house.HouseOwner ?? 0, true);
            }

            // set player properties for house to keep
            var player = PlayerManager.FindByGuid(keepHouse.HouseOwner ?? 0, out bool isOnline);
            if (player == null)
            {
                log.Error($"{session.Player.Name}.HandleHouseSelect({houseIdx}) - couldn't find HouseOwner {keepHouse.HouseOwner} for {keepHouse.Name} ({keepHouse.Guid})");
                return;
            }

            player.HouseId = keepHouse.HouseId;
            player.HouseInstance = keepHouse.Guid.Full;

            player.SaveBiotaToDatabase();

            // update house panel for current player
            var actionChain = new ActionChain();
            actionChain.AddDelaySeconds(3.0f);  // wait for slumlord inventory biotas above to save
            actionChain.AddAction(session.Player, session.Player.HandleActionQueryHouse);
            actionChain.EnqueueChain();
        }

        [CommandHandler("debugcast", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Shows debug information about the current magic casting state")]
        public static void HandleDebugCast(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            var physicsObj = session.Player.PhysicsObj;

            var pendingActions = physicsObj.MovementManager.MoveToManager.PendingActions;
            var currAnim = physicsObj.PartArray.Sequence.CurrAnim;

            session.Network.EnqueueSend(new GameMessageSystemChat(session.Player.MagicState.ToString(), ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"IsMovingOrAnimating: {physicsObj.IsMovingOrAnimating}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"  IsAnimating: {physicsObj.IsAnimating}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"  PartArray.Sequence.is_first_cyclic(): {physicsObj.PartArray.Sequence.is_first_cyclic()}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"  CachedVelocity: {physicsObj.CachedVelocity}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"  Velocity: {physicsObj.Velocity}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"  MovementManager.MotionInterpreter.InterpretedState.HasCommands(): {physicsObj.MovementManager.MotionInterpreter.InterpretedState.HasCommands()}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"  MovementManager.MoveToManager.Initialized: {physicsObj.MovementManager.MoveToManager.Initialized}", ChatMessageType.Broadcast));

            session.Network.EnqueueSend(new GameMessageSystemChat($"TransientState: {physicsObj.TransientState}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"State: {physicsObj.State}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"JumpedThisFrame: {physicsObj.JumpedThisFrame}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"Acceleration: {physicsObj.Acceleration}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"Omega: {physicsObj.Omega}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"CollidingWithEnvironment: {physicsObj.CollidingWithEnvironment}", ChatMessageType.Broadcast));            

            session.Network.EnqueueSend(new GameMessageSystemChat($"PendingActions: {pendingActions.Count}", ChatMessageType.Broadcast));
            session.Network.EnqueueSend(new GameMessageSystemChat($"CurrAnim: {currAnim?.Value.Anim.ID:X8}", ChatMessageType.Broadcast));
        }

        [CommandHandler("fixcast", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Fixes magic casting if locked up for an extended time")]
        public static void HandleFixCast(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            var magicState = session.Player.MagicState;

            if (magicState.IsCasting && DateTime.UtcNow - magicState.StartTime > TimeSpan.FromSeconds(5))
            {
                session.Network.EnqueueSend(new GameEventCommunicationTransientString(session, "Fixed casting state"));
                session.Player.SendUseDoneEvent();
                magicState.OnCastDone();
            }
        }

        [CommandHandler("castmeter", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Shows the fast casting efficiency meter")]
        public static void HandleCastMeter(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            if (parameters.Length == 0)
            {
                session.Player.MagicState.CastMeter = !session.Player.MagicState.CastMeter;
            }
            else
            {
                if (parameters[0].Equals("on", StringComparison.OrdinalIgnoreCase))
                    session.Player.MagicState.CastMeter = true;
                else
                    session.Player.MagicState.CastMeter = false;
            }
            session.Network.EnqueueSend(new GameMessageSystemChat($"Cast efficiency meter {(session.Player.MagicState.CastMeter ? "enabled" : "disabled")}", ChatMessageType.Broadcast));
        }

        private static List<string> configList = new List<string>()
        {
            "Common settings:\nConfirmVolatileRareUse, MainPackPreferred, SalvageMultiple, SideBySideVitals, UseCraftSuccessDialog",
            "Interaction settings:\nAcceptLootPermits, AllowGive, AppearOffline, AutoAcceptFellowRequest, DragItemOnPlayerOpensSecureTrade, FellowshipShareLoot, FellowshipShareXP, IgnoreAllegianceRequests, IgnoreFellowshipRequests, IgnoreTradeRequests, UseDeception",
            "UI settings:\nCoordinatesOnRadar, DisableDistanceFog, DisableHouseRestrictionEffects, DisableMostWeatherEffects, FilterLanguage, LockUI, PersistentAtDay, ShowCloak, ShowHelm, ShowTooltips, SpellDuration, TimeStamp, ToggleRun, UseMouseTurning",
            "Chat settings:\nHearAllegianceChat, HearGeneralChat, HearLFGChat, HearRoleplayChat, HearSocietyChat, HearTradeChat, HearPKDeaths, StayInChatMode",
            "Combat settings:\nAdvancedCombatUI, AutoRepeatAttack, AutoTarget, LeadMissileTargets, UseChargeAttack, UseFastMissiles, ViewCombatTarget, VividTargetingIndicator",
            "Character display settings:\nDisplayAge, DisplayAllegianceLogonNotifications, DisplayChessRank, DisplayDateOfBirth, DisplayFishingSkill, DisplayNumberCharacterTitles, DisplayNumberDeaths"
        };

        /// <summary>
        /// Mapping of GDLE -> ACE CharacterOptions
        /// </summary>
        private static Dictionary<string, string> translateOptions = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase)
        {
            // Common
            { "ConfirmVolatileRareUse", "ConfirmUseOfRareGems" },
            { "MainPackPreferred", "UseMainPackAsDefaultForPickingUpItems" },
            { "SalvageMultiple", "SalvageMultipleMaterialsAtOnce" },
            { "SideBySideVitals", "SideBySideVitals" },
            { "UseCraftSuccessDialog", "UseCraftingChanceOfSuccessDialog" },

            // Interaction
            { "AcceptLootPermits", "AcceptCorpseLootingPermissions" },
            { "AllowGive", "LetOtherPlayersGiveYouItems" },
            { "AppearOffline", "AppearOffline" },
            { "AutoAcceptFellowRequest", "AutomaticallyAcceptFellowshipRequests" },
            { "DragItemOnPlayerOpensSecureTrade", "DragItemToPlayerOpensTrade" },
            { "FellowshipShareLoot", "ShareFellowshipLoot" },
            { "FellowshipShareXP", "ShareFellowshipExpAndLuminance" },
            { "IgnoreAllegianceRequests", "IgnoreAllegianceRequests" },
            { "IgnoreFellowshipRequests", "IgnoreFellowshipRequests" },
            { "IgnoreTradeRequests", "IgnoreAllTradeRequests" },
            { "UseDeception", "AttemptToDeceiveOtherPlayers" },

            // UI
            { "CoordinatesOnRadar", "ShowCoordinatesByTheRadar" },
            { "DisableDistanceFog", "DisableDistanceFog" },
            { "DisableHouseRestrictionEffects", "DisableHouseRestrictionEffects" },
            { "DisableMostWeatherEffects", "DisableMostWeatherEffects" },
            { "FilterLanguage", "FilterLanguage" },
            { "LockUI", "LockUI" },
            { "PersistentAtDay", "AlwaysDaylightOutdoors" },
            { "ShowCloak", "ShowYourCloak" },
            { "ShowHelm", "ShowYourHelmOrHeadGear" },
            { "ShowTooltips", "Display3dTooltips" },
            { "SpellDuration", "DisplaySpellDurations" },
            { "TimeStamp", "DisplayTimestamps" },
            { "ToggleRun", "RunAsDefaultMovement" },
            { "UseMouseTurning", "UseMouseTurning" },

            // Chat
            { "HearAllegianceChat", "ListenToAllegianceChat" },
            { "HearGeneralChat", "ListenToGeneralChat" },
            { "HearLFGChat", "ListenToLFGChat" },
            { "HearRoleplayChat", "ListentoRoleplayChat" },
            { "HearSocietyChat", "ListenToSocietyChat" },
            { "HearTradeChat", "ListenToTradeChat" },
            { "HearPKDeaths", "ListenToPKDeathMessages" },
            { "StayInChatMode", "StayInChatModeAfterSendingMessage" },

            // Combat
            { "AdvancedCombatUI", "AdvancedCombatInterface" },
            { "AutoRepeatAttack", "AutoRepeatAttacks" },
            { "AutoTarget", "AutoTarget" },
            { "LeadMissileTargets", "LeadMissileTargets" },
            { "UseChargeAttack", "UseChargeAttack" },
            { "UseFastMissiles", "UseFastMissiles" },
            { "ViewCombatTarget", "KeepCombatTargetsInView" },
            { "VividTargetingIndicator", "VividTargetingIndicator" },

            // Character Display
            { "DisplayAge", "AllowOthersToSeeYourAge" },
            { "DisplayAllegianceLogonNotifications", "ShowAllegianceLogons" },
            { "DisplayChessRank", "AllowOthersToSeeYourChessRank" },
            { "DisplayDateOfBirth", "AllowOthersToSeeYourDateOfBirth" },
            { "DisplayFishingSkill", "AllowOthersToSeeYourFishingSkill" },
            { "DisplayNumberCharacterTitles", "AllowOthersToSeeYourNumberOfTitles" },
            { "DisplayNumberDeaths", "AllowOthersToSeeYourNumberOfDeaths" },
        };

        /// <summary>
        /// Manually sets a character option on the server. Use /config list to see a list of settings.
        /// </summary>
        [CommandHandler("config", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 1, "Manually sets a character option on the server.\nUse /config list to see a list of settings.", "<setting> <on/off>")]
        public static void HandleConfig(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            if (!PropertyManager.GetBool("player_config_command").Item)
            {
                session.Network.EnqueueSend(new GameMessageSystemChat("The command \"config\" is not currently enabled on this server.", ChatMessageType.Broadcast));
                return;
            }

            // /config list - show character options
            if (parameters[0].Equals("list", StringComparison.OrdinalIgnoreCase))
            {
                foreach (var line in configList)
                    session.Network.EnqueueSend(new GameMessageSystemChat(line, ChatMessageType.Broadcast));

                return;
            }

            // translate GDLE CharacterOptions for existing plugins
            if (!translateOptions.TryGetValue(parameters[0], out var param) || !Enum.TryParse(param, out CharacterOption characterOption))
            {
                session.Network.EnqueueSend(new GameMessageSystemChat($"Unknown character option: {parameters[0]}", ChatMessageType.Broadcast));
                return;
            }

            var option = session.Player.GetCharacterOption(characterOption);

            // modes of operation:
            // on / off / toggle

            // - if none specified, default to toggle
            var mode = "toggle";

            if (parameters.Length > 1)
            {
                if (parameters[1].Equals("on", StringComparison.OrdinalIgnoreCase))
                    mode = "on";
                else if (parameters[1].Equals("off", StringComparison.OrdinalIgnoreCase))
                    mode = "off";
            }

            // set character option
            if (mode.Equals("on"))
                option = true;
            else if (mode.Equals("off"))
                option = false;
            else
                option = !option;

            session.Player.SetCharacterOption(characterOption, option);

            session.Network.EnqueueSend(new GameMessageSystemChat($"Character option {parameters[0]} is now {(option ? "on" : "off")}.", ChatMessageType.Broadcast));

            // update client
            session.Network.EnqueueSend(new GameEventPlayerDescription(session));
        }

        /// <summary>
        /// Force resend of all visible objects known to this player. Can fix rare cases of invisible object bugs.
        /// Can only be used once every 5 mins max.
        /// </summary>
        [CommandHandler("objsend", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Force resend of all visible objects known to this player. Can fix rare cases of invisible object bugs. Can be used once every 5 minutes.")]
        public static void HandleObjSend(Session session, params string[] parameters)
        {
            // a good repro spot for this is the first room after the door in facility hub
            // in the portal drop / staircase room, the VisibleCells do not have the room after the door
            // however, the room after the door *does* have the portal drop / staircase room in its VisibleCells (the inverse relationship is imbalanced)
            // not sure how to fix this atm, seems like it triggers a client bug..

            if (DateTime.UtcNow - session.Player.PrevObjSend < TimeSpan.FromMinutes(5))
            {
                session.Player.SendTransientError("You have used this command too recently!");
                return;
            }

            var creaturesOnly = parameters.Length > 0 && parameters[0].Contains("creature", StringComparison.OrdinalIgnoreCase);

            var knownObjs = session.Player.GetKnownObjects();

            foreach (var knownObj in knownObjs)
            {
                if (creaturesOnly && !(knownObj is Creature))
                    continue;

                session.Player.RemoveTrackedObject(knownObj, false);
                session.Player.TrackObject(knownObj);
            }
            session.Player.PrevObjSend = DateTime.UtcNow;
        }

        /// <summary>
        /// JawnTide: /fi resends every monster and NPC this player knows about, WITHOUT deleting them first
        /// (same approach as ACE-DreamWeave). The old /fi deleted and recreated every object around the player,
        /// including other players and items, so client plugins saw everything vanish and reappear and spammed chat.
        /// Players are left out on purpose. /objsend is still there for a full delete-and-resend.
        /// </summary>
        [CommandHandler("fi", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Resends nearby monsters and NPCs to your client, to fix invisible creature bugs.")]
        [CommandHandler("fixinvisible", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Resends nearby monsters and NPCs to your client, to fix invisible creature bugs.")]
        public static void HandleFixInvisible(Session session, params string[] parameters)
        {
            // RequiresWorld only checks CurrentLandblock; PhysicsObj (and ObjMaint) can still be null while entering the world
            if (session.Player.PhysicsObj == null)
                return;

            var cooldown = Math.Max(1, PropertyManager.GetLong("fi_cooldown_seconds").Item);
            if (DateTime.UtcNow - session.Player.PrevFixInvisible < TimeSpan.FromSeconds(cooldown))
            {
                session.Player.SendTransientError("You have used this command too recently!");
                return;
            }

            var resent = 0;

            foreach (var creature in session.Player.ObjMaint.GetKnownObjectsValuesAsCreature())
            {
                if (creature is Player)
                    continue;

                // same check TrackObject makes, so the count matches what was actually sent
                if (creature.Visibility && !session.Player.Adminvision)
                    continue;

                session.Player.TrackObject(creature);
                resent++;
            }

            session.Player.PrevFixInvisible = DateTime.UtcNow;

            session.Network.EnqueueSend(new GameMessageSystemChat($"Resent {resent} creature{(resent == 1 ? "" : "s")} to your client.", ChatMessageType.Broadcast));
        }

        // show player ace server versions
        [CommandHandler("aceversion", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Shows this server's version data")]
        public static void HandleACEversion(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            if (!PropertyManager.GetBool("version_info_enabled").Item)
            {
                session.Network.EnqueueSend(new GameMessageSystemChat("The command \"aceversion\" is not currently enabled on this server.", ChatMessageType.Broadcast));
                return;
            }

            var msg = ServerBuildInfo.GetVersionInfo();

            session.Network.EnqueueSend(new GameMessageSystemChat(msg, ChatMessageType.WorldBroadcast));
        }

        // reportbug < code | content > < description >
        [CommandHandler("reportbug", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 2,
            "Generate a Bug Report",
            "<category> <description>\n" +
            "This command generates a URL for you to copy and paste into your web browser to submit for review by server operators and developers.\n" +
            "Category can be the following:\n" +
            "Creature\n" +
            "NPC\n" +
            "Item\n" +
            "Quest\n" +
            "Recipe\n" +
            "Landblock\n" +
            "Mechanic\n" +
            "Code\n" +
            "Other\n" +
            "For the first three options, the bug report will include identifiers for what you currently have selected/targeted.\n" +
            "After category, please include a brief description of the issue, which you can further detail in the report on the website.\n" +
            "Examples:\n" +
            "/reportbug creature Drudge Prowler is over powered\n" +
            "/reportbug npc Ulgrim doesn't know what to do with Sake\n" +
            "/reportbug quest I can't enter the portal to the Lost City of Frore\n" +
            "/reportbug recipe I cannot combine Bundle of Arrowheads with Bundle of Arrowshafts\n" +
            "/reportbug code I was killed by a Non-Player Killer\n"
            )]
        public static void HandleReportbug(Session session, params string[] parameters)
        {
            return;

            if (!PropertyManager.GetBool("reportbug_enabled").Item)
            {
                session.Network.EnqueueSend(new GameMessageSystemChat("The command \"reportbug\" is not currently enabled on this server.", ChatMessageType.Broadcast));
                return;
            }

            var category = parameters[0];
            var description = "";

            for (var i = 1; i < parameters.Length; i++)
                description += parameters[i] + " ";

            description = description.Trim();

            switch (category.ToLower())
            {
                case "creature":
                case "npc":
                case "quest":
                case "item":
                case "recipe":
                case "landblock":
                case "mechanic":
                case "code":
                case "other":
                    break;
                default:
                    category = "Other";
                    break;
            }

            var sn = ConfigManager.Config.Server.WorldName;
            var c = session.Player.Name;

            var st = "ACE";

            //var versions = ServerBuildInfo.GetVersionInfo();
            var databaseVersion = DatabaseManager.World.GetVersion();
            var sv = ServerBuildInfo.FullVersion;
            var pv = databaseVersion.PatchVersion;

            //var ct = PropertyManager.GetString("reportbug_content_type").Item;
            var cg = category.ToLower();

            var w = "";
            var g = "";

            if (cg == "creature" || cg == "npc" || cg == "item")
            {
                var objectId = new ObjectGuid();
                if (session.Player.HealthQueryTarget.HasValue || session.Player.ManaQueryTarget.HasValue || session.Player.CurrentAppraisalTarget.HasValue)
                {
                    if (session.Player.HealthQueryTarget.HasValue)
                        objectId = new ObjectGuid((uint)session.Player.HealthQueryTarget);
                    else if (session.Player.ManaQueryTarget.HasValue)
                        objectId = new ObjectGuid((uint)session.Player.ManaQueryTarget);
                    else
                        objectId = new ObjectGuid((uint)session.Player.CurrentAppraisalTarget);

                    //var wo = session.Player.CurrentLandblock?.GetObject(objectId);

                    var wo = session.Player.FindObject(objectId.Full, Player.SearchLocations.Everywhere);

                    if (wo != null)
                    {
                        w = $"{wo.WeenieClassId}";
                        g = $"0x{wo.Guid:X8}";
                    }
                }
            }

            var l = session.Player.Location.ToLOCString();

            var issue = description;

            var urlbase = $"https://www.accpp.net/bug?";

            var url = urlbase;
            if (sn.Length > 0)
                url += $"sn={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(sn))}";
            if (c.Length > 0)
                url += $"&c={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(c))}";
            if (st.Length > 0)
                url += $"&st={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(st))}";
            if (sv.Length > 0)
                url += $"&sv={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(sv))}";
            if (pv.Length > 0)
                url += $"&pv={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(pv))}";
            //if (ct.Length > 0)
            //    url += $"&ct={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(ct))}";
            if (cg.Length > 0)
            {
                if (cg == "npc")
                    cg = cg.ToUpper();
                else
                    cg = char.ToUpper(cg[0]) + cg.Substring(1);
                url += $"&cg={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(cg))}";
            }
            if (w.Length > 0)
                url += $"&w={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(w))}";
            if (g.Length > 0)
                url += $"&g={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(g))}";
            if (l.Length > 0)
                url += $"&l={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(l))}";
            if (issue.Length > 0)
                url += $"&i={Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(issue))}";

            var msg = "\n\n\n\n";
            msg += "Bug Report - Copy and Paste the following URL into your browser to submit a bug report\n";
            msg += "-=-\n";
            msg += $"{url}\n";
            msg += "-=-\n";
            msg += "\n\n\n\n";

            session.Network.EnqueueSend(new GameMessageSystemChat(msg, ChatMessageType.AdminTell));
        }


        [CommandHandler("arena", AccessLevel.Player, CommandHandlerFlag.None, 1,
            "The arena command is used to join an arena event or get information about arena statistics")]
        public static void HandleArena(Session session, params string[] parameters)
        {
            log.Debug($"HandleArena called for player = {session.Player?.Name}, params = {string.Join(" ", parameters)}");

            if (!CheckPlayerCommandRateLimit(session))
                return;

            if (parameters.Count() < 1)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters.  See the arena help file below for valid parameters.");
                parameters[0] = "help";
            }            

            var actionType = parameters[0];

            switch (actionType?.ToLower())
            {
                case "join":

                    string eventType = "1v1";
                    string param2 = string.Empty;
                    uint? queueArena = null;
                    if (parameters.Length > 1)
                    {
                        eventType = parameters[1];

                        // JawnTide: One Ten has its own 1v1 queue
                        if (eventType.ToLower() == "110" || eventType.ToLower() == "oneten")
                        {
                            eventType = "1v1";
                            queueArena = 0x039D;
                        }

                        if(!ArenaManager.IsValidEventType(eventType))
                        {
                            CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters.  The Join command does not support the event type {eventType}. Proper syntax is as follows...\n  To join a 1v1 arena match: /arena join\n  To join a specific type of arena match, replace eventType with the string code for the type of match you want to join, such as 1v1, 2v2, ffa or tugak. : /arena join eventType\n  To get your current character's stats: /arena stats\n  To get a named character's stats, replace characterName with the target character's name: /arena stats characterName");
                            return;
                        }

                        if (parameters.Length > 2)
                        {
                            param2 = parameters[2];
                        }                        
                    }

                    if(eventType.ToLower().Equals("group"))
                    {
                        //Get a list of players in the fellowship
                        Fellowship firstPlayerFellowship = session.Player.Fellowship;
                        if (firstPlayerFellowship != null)
                        {
                            //Don't allow groups under 3 in size
                            if(firstPlayerFellowship.FellowshipMembers.Count() < 3)
                            {
                                CommandHandlerHelper.WriteOutputInfo(session, $"You must have a fellowship with at least 3 members to queue for a group fight");
                                return;
                            }

                            //For each player in the fellow, set the Team and add to queue
                            //If any players don't meet criteria, report that back and don't allow to join queue
                            List<string> failureMessages = new List<string>();
                            Guid teamGuid = Guid.NewGuid();
                            int maxOpposingTeamSize = int.TryParse(param2, out int result) ? result : 9;
                            if (maxOpposingTeamSize > 9)
                                maxOpposingTeamSize = 9;
                            if (maxOpposingTeamSize < 3)
                                maxOpposingTeamSize = 3;

                            foreach (var fellowMemberId in firstPlayerFellowship.FellowshipMembers.Keys.OrderBy(x=> x == session.Player.CharacterTitleId))
                            {
                                var fellowMemberPlayer = PlayerManager.GetOnlinePlayer(fellowMemberId);
                                if(fellowMemberPlayer == null)
                                {
                                    continue;
                                }

                                string queueResultMsg = JoinArenaQueue(fellowMemberPlayer, eventType.ToLower(), out bool queueIsSuccess, teamGuid, maxOpposingTeamSize);
                                if (!queueIsSuccess)
                                {
                                    failureMessages.Add($"{fellowMemberPlayer.Character.Name}: {queueResultMsg}");
                                }
                            }

                            if (failureMessages.Count() > 0)
                            {
                                //Remove all from queue if anyone in the fellow failed
                                ArenaManager.RemoveTeamFromQueue(teamGuid);

                                string returnMessage = "Your team failed to queue for the following reasons...\n\n";
                                foreach(var msg in failureMessages)
                                {
                                    returnMessage += msg + "\n";
                                }

                                CommandHandlerHelper.WriteOutputInfo(session, returnMessage);
                                return;
                            }
                            else
                            {                                
                                var successMessage = "Your team has successfully queued for a group arena match with the following team members. Please ensure your entire team remains elegible as an online player killer who is not PK tagged.\n\n";
                                var globalMessage = $"{session.Player.Character.Name} has queued a new team of {firstPlayerFellowship.FellowshipMembers.Count()} players for a group arena match, accepting challenging teams with up to {maxOpposingTeamSize} players";
                                foreach (var fellowMemberId in firstPlayerFellowship.FellowshipMembers.Keys)
                                {
                                    var fellowMemberPlayer = PlayerManager.GetOnlinePlayer(fellowMemberId);
                                    if (fellowMemberPlayer == null)
                                    {
                                        continue;
                                    }

                                    successMessage += fellowMemberPlayer.Character.Name + "\n";
                                }
                                CommandHandlerHelper.WriteOutputInfo(session, successMessage);
                                PlayerManager.BroadcastToAll(new GameMessageSystemChat(globalMessage, ChatMessageType.Broadcast));
                                return;
                            }
                        }
                        else
                        {
                            CommandHandlerHelper.WriteOutputInfo(session, $"You must have a fellowship with at least 3 members to queue for a group fight");
                            return;
                        }                            

                        break;
                    }

                    string resultMsg = JoinArenaQueue(session.Player, eventType.ToLower(), out bool isSuccess, null, 9, queueArena);
                    if (resultMsg != null)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, resultMsg);
                        return;
                    }
                    break;

                case "cancel":
                    
                    ArenaManager.PlayerCancel(session.Player.Character.Id);

                    break;

                case "forfeit":
                    CommandHandlerHelper.WriteOutputInfo(session, "Forfeit feature not yet supported, check back later");
                    break;

                case "observe":
                case "watch":
                    string eventIdParam = "";

                    if(!PropertyManager.GetBool("arena_allow_observers").Item)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"The arena observer feature is currently disabled");
                        return;
                    }

                    if (parameters.Length != 2)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters. The {actionType} command requires an EventID parameter to specify which event to join as an observer. Use the \"/arena info\" command to list all active arena events, including their EventID values.\nUsage: To watch an arena event as an observer /arena watch EventID");
                        return;
                    }

                    //Parse EventID param to int and verify it corresponds to an active event
                    int eventID = 0;
                    eventIdParam = parameters[1];
                    try
                    {
                        eventID = int.Parse(eventIdParam);
                    }
                    catch(Exception)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters. Invalid EventID value {eventIdParam}\nThe {actionType} command requires an EventID parameter to specify which event to join as an observer. Use the \"/arena info\" command to list all active arena events, including their EventID values.\nUsage: To watch an arena event as an observer /arena watch EventID");
                        return;
                    }

                    var arenaEvent = ArenaManager.GetActiveEvents().FirstOrDefault(x => x.Id == eventID);
                    if(arenaEvent != null)
                    {
                        ArenaManager.ObserveEvent(session.Player, eventID);
                    }
                    else
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters. EventID {eventIdParam} does not correspond to an active arena event\nThe {actionType} command requires an EventID parameter to specify which event to join as an observer. Use the \"/arena info\" command to list all active arena events, including their EventID values.\nUsage: To watch an arena event as an observer /arena watch EventID");
                        return;
                    }

                    break;                        

                case "info":

                    var queuedPlayers = ArenaManager.GetQueuedPlayers();
                    var queuedOnes = queuedPlayers.Where(x => x.EventType.ToLower().Equals("1v1") && x.QueueArena == null);
                    var queuedOneTen = queuedPlayers.Where(x => x.EventType.ToLower().Equals("1v1") && x.QueueArena == 0x039D);
                    var longestOneTenWait = queuedOneTen.Count() > 0 ? (DateTime.Now - queuedOneTen.Min(x => x.CreateDateTime)) : new TimeSpan(0);
                    var queuedTwos = queuedPlayers.Where(x => x.EventType.ToLower().Equals("2v2"));
                    var queuedFFA = queuedPlayers.Where(x => x.EventType.ToLower().Equals("ffa"));
                    var queuedGroup = queuedPlayers.Where(x => x.EventType.ToLower().Equals("group"));
                    var queuedTugak = queuedPlayers.Where(x => x.EventType.ToLower().Equals("tugak"));
                    var longestOnesWait = queuedOnes.Count() > 0 ? (DateTime.Now - queuedOnes.Min(x => x.CreateDateTime)) : new TimeSpan(0);
                    var longestTwosWait = queuedTwos.Count() > 0 ? (DateTime.Now - queuedTwos.Min(x => x.CreateDateTime)) : new TimeSpan(0);
                    var longestFFAWait = queuedFFA.Count() > 0 ? (DateTime.Now - queuedFFA.Min(x => x.CreateDateTime)) : new TimeSpan(0);
                    var longestTugakWait = queuedTugak.Count() > 0 ? (DateTime.Now - queuedTugak.Min(x => x.CreateDateTime)) : new TimeSpan(0);

                    string queueInfo = $"Current Arena Queues\n  1v1: {queuedOnes.Count()} players queued with longest wait at {string.Format("{0:%h}h {0:%m}m {0:%s}s", longestOnesWait)}\n  One Ten (110): {queuedOneTen.Count()} players queued with longest wait at {string.Format("{0:%h}h {0:%m}m {0:%s}s", longestOneTenWait)}\n  2v2: {queuedTwos.Count()} players queued, with longest wait at {string.Format("{0:%h}h {0:%m}m {0:%s}s", longestTwosWait)}\n  FFA: {queuedFFA.Count()} players queued, with longest wait at {string.Format("{0:%h}h {0:%m}m {0:%s}s", longestFFAWait)}\n  Tugak: {queuedTugak.Count()} players queued, with longest wait at {string.Format("{0:%h}h {0:%m}m {0:%s}s", longestTugakWait)}\n  Group:";

                    var queuedGroupTeams = queuedGroup.Select(x => x.TeamGuid).Distinct();
                    foreach (var queuedTeam in queuedGroupTeams)
                    {
                        var teamMembers = queuedGroup.Where(x => x.TeamGuid == queuedTeam);
                        var leader = teamMembers.OrderBy(x => x.CreateDateTime).First();
                        queueInfo += $"\n\n    Team Leader: {leader.CharacterName}\n    Num Players: {teamMembers.Count()}\n    Max Opponents: {leader.MaxOpposingTeamSize}\n    Time Queued: {String.Format("{0:%h}h {0:%m}m {0:%s}s", DateTime.Now - leader.CreateDateTime)}";
                    }

                    var activeEvents = ArenaManager.GetActiveEvents();
                    var eventsOnes = activeEvents.Where(x => x.EventType.ToLower().Equals("1v1"));
                    var eventsTwos = activeEvents.Where(x => x.EventType.ToLower().Equals("2v2"));
                    var eventsFFA = activeEvents.Where(x => x.EventType.ToLower().Equals("ffa"));
                    var eventsGroup = activeEvents.Where(x => x.EventType.ToLower().Equals("group"));
                    var eventsTugak = activeEvents.Where(x => x.EventType.ToLower().Equals("tugak"));

                    string onesEventInfo = eventsOnes.Count() == 0 ? "No active events" : "";
                    foreach (var ev in eventsOnes)
                    {
                        onesEventInfo += $"\n    EventID: {(ev.Id < 1 ? "Pending" : ev.Id.ToString())}\n" +
                                         $"    Arena: {ArenaManager.GetArenaNameByLandblock(ev.Location)}\n" +
                                         $"    Players:\n    {ev.PlayersDisplay}\n" +
                                         $"    Time Remaining: {ev.TimeRemainingDisplay}\n";
                    }

                    string twosEventInfo = eventsTwos.Count() == 0 ? "No active events" : "";
                    foreach (var ev in eventsTwos)
                    {
                        twosEventInfo += $"\n    EventID: {(ev.Id < 1 ? "Pending" : ev.Id.ToString())}\n" +
                                         $"    Arena: {ArenaManager.GetArenaNameByLandblock(ev.Location)}\n" +
                                         $"    Players:\n    {ev.PlayersDisplay}\n" +
                                         $"    Time Remaining: {ev.TimeRemainingDisplay}\n";
                    }

                    string ffaEventInfo = eventsFFA.Count() == 0 ? "No active events" : "";
                    foreach (var ev in eventsFFA)
                    {
                        ffaEventInfo += $"\n    EventID: {(ev.Id < 1 ? "Pending" : ev.Id.ToString())}\n" +
                                         $"    Arena: {ArenaManager.GetArenaNameByLandblock(ev.Location)}\n" +
                                         $"    Players:\n    {ev.PlayersDisplay}\n" +
                                         $"    Time Remaining: {ev.TimeRemainingDisplay}\n";
                    }

                    string tugakEventInfo = eventsTugak.Count() == 0 ? "No active events" : "";
                    foreach (var ev in eventsTugak)
                    {
                        tugakEventInfo += $"\n    EventID: {(ev.Id < 1 ? "Pending" : ev.Id.ToString())}\n" +
                                         $"    Arena: {ArenaManager.GetArenaNameByLandblock(ev.Location)}\n" +
                                         $"    Players:\n    {ev.PlayersDisplay}\n" +
                                         $"    Time Remaining: {ev.TimeRemainingDisplay}\n";
                    }

                    string groupEventInfo = eventsGroup.Count() == 0 ? "No active events" : "";
                    foreach (var ev in eventsGroup)
                    {
                        groupEventInfo += $"\n    EventID: {(ev.Id < 1 ? "Pending" : ev.Id.ToString())}\n" +
                                         $"    Arena: {ArenaManager.GetArenaNameByLandblock(ev.Location)}\n" +
                                         $"    Players:\n    {ev.PlayersDisplay}\n" +
                                         $"    Time Remaining: {ev.TimeRemainingDisplay}\n";
                    }

                    string eventInfo = $"Active Arena Matches:\n  1v1: {onesEventInfo}\n  2v2: {twosEventInfo}\n  FFA: {ffaEventInfo}\n  Tugak: {tugakEventInfo}\n  Group: {groupEventInfo}\n";

                    CommandHandlerHelper.WriteOutputInfo(session, $"*********\n{queueInfo}\n\n{eventInfo}\n*********\n");
                    break;

                case "stats":                

                    string returnMsg;
                    if (parameters.Count() >= 2)
                    {
                        string playerParam = "";
                        for(int i = 1; i < parameters.Length; i++)
                        {
                            playerParam += i == 1 ? parameters[i] : $" {parameters[i]}";
                        }

                        var targetPlayer = PlayerManager.GetAllPlayers().FirstOrDefault(x => x.Name.ToLower().Equals(playerParam.ToLower()));
                        if(targetPlayer != null)
                        {
                            var targetOnlinePlayer = PlayerManager.GetOnlinePlayer(targetPlayer.Guid);
                            var targetOfflinePlayer = PlayerManager.GetOfflinePlayer(targetPlayer.Guid);

                            returnMsg = GetArenaStats(targetOnlinePlayer != null ? targetOnlinePlayer.Character.Id : (targetOfflinePlayer != null ? targetOfflinePlayer.Biota.Id : 0), targetPlayer.Name);
                        }
                        else
                        {
                            returnMsg = $"Unable to find a player named {playerParam}";
                        }
                    }
                    else
                    {
                        returnMsg = GetArenaStats(session.Player.Character.Id, session.Player.Character.Name);
                    }
                    
                    CommandHandlerHelper.WriteOutputInfo(session, returnMsg);
                    break;

                case "rank":

                    StringBuilder rankReturnMsg = new StringBuilder();
                    string eventTypeParam = "";
                    if (parameters.Count() >= 2)
                    {
                        eventTypeParam = parameters[1];
                    }

                    bool validParam = false;
                    if(eventTypeParam.ToLower().Equals("1v1") ||
                        eventTypeParam.ToLower().Equals("110") ||
                        eventTypeParam.ToLower().Equals("2v2") ||
                        eventTypeParam.ToLower().Equals("ffa") ||
                        eventTypeParam.ToLower().Equals("tugak"))
                    {
                        validParam = true;
                    }

                    if (!validParam)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, "Invalid Event Type Parameter\nUsage: /arena rank {eventType}\nExample: /arena rank 1v1");
                        break;
                    }

                    List<ArenaCharacterStats> topTen = DatabaseManager.Log.GetArenaTopRankedByEventType(eventTypeParam.ToLower());
                   
                    rankReturnMsg.Append($"***** Top Ten {eventTypeParam.ToLower()} Players *****\n\n");
                    for (int i = 0; i < topTen.Count(); i++)
                    {
                        var currStats = topTen[i];
                        rankReturnMsg.Append($"  Rank #{i + 1} - {currStats.CharacterName}\n  Rank Points: {currStats.RankPoints}\n  Total Matches: {currStats.TotalMatches}\n  Total Wins: {currStats.TotalWins}\n  Total Draws: {currStats.TotalDraws}\n  Total Losses: {currStats.TotalLosses}\n\n");
                    }

                    rankReturnMsg.Append($"**********\n");
                    CommandHandlerHelper.WriteOutputInfo(session, rankReturnMsg.ToString());

                    break;

                default:
                    CommandHandlerHelper.WriteOutputInfo(session, $"Arena Commands...\n\n  To join a 1v1 arena match: /arena join\n\n  To join a specific type of arena match: /arena join eventType\n  (replace eventType with the string code for the type of match you want to join; 1v1, 2v2, FFA, Tugak or Group)\n\n  To join a 1v1 at One Ten only: /arena join 110\n\n  To leave an arena queue or stop observing a match: /arena cancel\n\n  To get info about players in an arena queue and active arena matches: /arena info\n\n  To get your current character's stats: /arena stats\n\n  To get a named character's stats: /arena stats characterName\n  (replace characterName with the target character's name)\n\n  To get rank leaderboard by event type: /arena rank eventType\n  (replace eventType with the string code for the type of match you want ranking for; 1v1, 110, 2v2, Tugak or FFA)\n\n  To watch a match as a silent observer: /arena watch EventID\n  (use /arena info to get the EventID of an active arena match and use that value in the command)\n\n    To get this help file: /arena help\n");
                    return;
            }
        }

        private static string JoinArenaQueue(Player player, string eventType, out bool isSuccess, Guid? teamGuid = null, int maxOpposingTeamSize = 9, uint? queueArena = null)
        {
            //Whitelist specific clans to participate
            uint? monarchId = player.MonarchId;
            string monarchName = player.Name;
            var playerAllegiance = AllegianceManager.GetAllegiance(player);
            if (playerAllegiance != null && playerAllegiance.MonarchId.HasValue)
            {
                monarchId = playerAllegiance.MonarchId;
                monarchName = playerAllegiance.Monarch.Player.Name;
            }

            //var whiteListId = monarchId.HasValue ? (int)monarchId.Value : (int)player.Character.Id;
            //var isWhitelisted = TownControlAllegiances.IsAllowedAllegiance(whiteListId);

            //if (!isWhitelisted)
            //{
            //    isSuccess = false;
            //    return "To participate in an Arena match your monarch must be whitelisted.  Please reach out to an admin to get whitelisted.  This helps prevent abuse, apologies for the inconvenience.";
            //}

            //Blacklist specific players
            var blacklistString = PropertyManager.GetString("arenas_blacklist").Item;
            if (!string.IsNullOrEmpty(blacklistString))
            {
                var blacklist = blacklistString.Split(',');
                foreach (var charIdString in blacklist)
                {
                    if (uint.TryParse(charIdString, out uint charId) && (player.Character.Id == charId || monarchId == charId))
                    {
                        isSuccess = false;
                        return "You are blacklisted from joining Arena events.  Contact an admin if you believe this is a mistake.";
                    }
                }
            }            

            if (player.IsTinker)
            {
                isSuccess = false;
                return "Tinker characters cannot join arena events.";
            }

            var minLevel = PropertyManager.GetLong("arenas_min_level").Item;
            if (player.Level < minLevel)
            {
                isSuccess = false;
                return $"You must be at least level {minLevel} to join an arena match";
            }

            if (player.IsArenaObserver ||
                player.IsPendingArenaObserver ||
                player.CloakStatus == CloakStatus.On)
            {
                isSuccess = false;
                return $"You cannot join an arena queue while you're watching an arena event. Use /arena cancel to stop watching the current event before you queue.";
            }

            if (!player.IsPK)
            {
                isSuccess = false;
                return $"You cannot join an arena queue until you are in a PK state";
            }

            if (player.PKTimerActive)
            {
                isSuccess = false;
                return $"You cannot join an arena queue while you are PK tagged";
            }

            string returnMsg;
            if(!ArenaManager.AddPlayerToQueue(
                player.Character.Id,
                player.Character.Name,
                player.Level,
                eventType,
                monarchId.HasValue ? monarchId.Value : player.Character.Id,
                monarchName,
                player.Session.EndPointC2S?.Address?.ToString(),
                out returnMsg,
                teamGuid,
                maxOpposingTeamSize,
                queueArena))
            {
                isSuccess = false;
                return returnMsg;
            }

            isSuccess = true;
            return $"You have successfully joined the {eventType} arena queue";
        }

        private static string GetArenaStats(uint characterId, string characterName)
        {
            return DatabaseManager.Log.GetArenaStatsByCharacterId(characterId, characterName);
        }

        

        [CommandHandler("ForceLogoffStuckCharacter", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, "Force log off of character that's stuck in game.  Is only allowed when initiated from a character that is on the same account as the target character.")]
        public static void HandleForceLogoffStuckCharacter(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            var playerName = "";
            if (parameters.Length > 0)
                playerName = string.Join(" ", parameters);

            Player target = null;

            if (!string.IsNullOrEmpty(playerName))
            {
                var plr = PlayerManager.FindByName(playerName);
                if (plr != null)
                {
                    target = PlayerManager.GetOnlinePlayer(plr.Guid);

                    if (target == null)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Unable to force log off for {plr.Name}: Player is not online.");
                        return;
                    }

                    //Verify the target is not the current player
                    if(session.Player.Guid == target.Guid)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Unable to force log off for {plr.Name}: You cannot target yourself, please try with a different character on same account.");
                        return;
                    }

                    //Verify the target is on the same account as the current player
                    if (session.AccountId != target.Account.AccountId)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Unable to force log off for {plr.Name}: Target must be within same account as the player who issues the logoff command. Please reach out for admin support.");
                        return;
                    }

                    DeveloperCommands.HandleForceLogoff(session, parameters);
                }
                else
                {
                    CommandHandlerHelper.WriteOutputInfo(session, $"Unable to force log off for {playerName}: Player not found.");
                    return;
                }
            }
            else
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters, please provide a player name for the player that needs to be logged off.");
                return;
            }            
        }

        // flagtinker
        // JawnTide: muleflag
        [CommandHandler("muleflag", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Permanently makes this character a mule: an extra pack slot (after relogging), and it never gains experience again. " +
            "Requirements: level 5 or lower and not a Tinker. This can't be undone.")]
        public static void HandleMuleFlag(Session session, params string[] parameters)
        {
            HandleMuleFlag(session, false);
        }

        private static void HandleMuleFlag(Session session, bool confirmed)
        {
            var player = session.Player;
            if (player == null)
                return;

            // flagged before (the old Ghost Mule system) but without the pack slot: just open it
            if (player.IsMule && player.AugmentationExtraPackSlot == 0)
            {
                player.FlagAsMule();
                return;
            }

            var error = player.GetMuleFlagError();
            if (error != null)
            {
                player.SendMessage(error);
                return;
            }

            if (!confirmed)
            {
                var msg = $"Make {player.Name} a mule? This is PERMANENT and can't be undone.\n\n" +
                          $"{player.Name} will never gain experience again and stays at level {player.Level ?? 1}. " +
                          "It gets an extra pack slot the next time you log in on it.";

                if (!player.ConfirmationManager.EnqueueSend(new Confirmation_Custom(player.Guid, () => HandleMuleFlag(session, true)), msg))
                    player.SendWeenieError(WeenieError.ConfirmationInProgress);
                return;
            }

            player.FlagAsMule();
        }

        [CommandHandler("flagtinker", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Permanently designates this character as a Tinker. " +
            "Requirements: character must be level 1 and the account must not already have a Tinker character. " +
            "All crafting skills will be auto-specialized and maxed. All offensive combat skills will be removed. " +
            "Strength, Endurance, Coordination and Focus are raised to 100 innate and all attributes are maxed. " +
            "Tinker characters stay level 1 (they earn no experience), cannot train or specialize new skills and do not suffer vitae on death. " +
            "Using it again on a Tinker refreshes it and upgrades its Tinkering Trinket. This is irreversible.")]
        public static void HandleFlagTinker(Session session, params string[] parameters)
        {
            HandleFlagTinker(session, false);
        }

        private static void HandleFlagTinker(Session session, bool confirmed)
        {
            var player = session.Player;

            if (player == null)
                return;

            // Already a Tinker: refresh (re-max the crafting skills and upgrade the Tinkering Trinket in
            // place with any spells added since it was made). FlagAsTinker is idempotent and grants a new
            // trinket only if the character holds none; the trinket is attuned, so it can't be passed on.
            if (player.IsTinker)
            {
                player.FlagAsTinker();
                return;
            }

            // JawnTide: a /muleflag mule can't also be a Tinker
            if (player.IsMule)
            {
                player.Session.Network.EnqueueSend(new GameMessageSystemChat("A mule cannot become a Tinker.", ChatMessageType.Broadcast));
                return;
            }

            // Must be level 1
            if ((player.Level ?? 0) > 1)
            {
                player.Session.Network.EnqueueSend(new GameMessageSystemChat("Only a level 1 character may be designated as a Tinker.", ChatMessageType.Broadcast));
                return;
            }

            // One Tinker per account
            var accountPlayers = PlayerManager.GetAccountPlayers(session.AccountId);
            if (accountPlayers != null && accountPlayers.Values.Any(p => p.IsTinker))
            {
                player.Session.Network.EnqueueSend(new GameMessageSystemChat("Your account already has a Tinker character. Only one Tinker is allowed per account.", ChatMessageType.Broadcast));
                return;
            }

            // Flagging is permanent: ask first. On Yes the checks above run again, then the character is flagged.
            if (!confirmed)
            {
                var msg = $"Make {player.Name} a Tinker? This is PERMANENT and cannot be undone.\n\n" +
                          "All crafting skills are specialized and maxed, Strength, Endurance, Coordination and Focus go to 100, " +
                          "and all combat skills are removed.\n\n" +
                          "This character stays level 1 forever, can't train new skills, and can't attack, cast spells on or heal other players.\n\n" +
                          "Only one Tinker is allowed per account.";

                if (!player.ConfirmationManager.EnqueueSend(new Confirmation_Custom(player.Guid, () => HandleFlagTinker(session, true)), msg))
                    player.SendWeenieError(WeenieError.ConfirmationInProgress);
                return;
            }

            player.FlagAsTinker();
        }

        // OfflineSwear <PatronName>
        [CommandHandler("OfflineSwear", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 1,
            "Swear allegiance to an offline character on the same account.", "OfflineSwear <PatronName>")]
        public static void HandleOfflineSwear(Session session, params string[] parameters)
        {
            var patronName = string.Join(" ", parameters);

            var onlinePlayer = PlayerManager.GetOnlinePlayer(patronName);
            var offlinePlayer = PlayerManager.GetOfflinePlayer(patronName);
            if (onlinePlayer != null)
            {
                if (onlinePlayer.Account.AccountId != session.AccountId)
                    CommandHandlerHelper.WriteOutputInfo(session, "The target character must be on the same account as this character!");
                else
                    CommandHandlerHelper.WriteOutputInfo(session, "That character is not offline!");
                return;
            }
            else if (offlinePlayer == null)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Could not find a character with that name!");
                return;
            }
            else if (offlinePlayer.Account.AccountId != session.AccountId)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "The target character must be on the same account as this character!");
                return;
            }
            else if (offlinePlayer.IsPendingDeletion || offlinePlayer.IsDeleted)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "The target must not be a deleted character!");
                return;
            }

            session.Player.OfflineSwearAllegiance(offlinePlayer.Guid.Full);
        }

        // seasonstatus
        [CommandHandler("seasonstatus", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Shows the current season day, XP cap, and your per-category XP budgets.")]
        public static void HandleSeasonStatus(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session)) return;

            if (!PropertyManager.GetBool("rolling_level_cap_enabled").Item ||
                PropertyManager.GetLong("rolling_level_cap_start_timestamp").Item <= 0)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "The season has not started yet.");
                return;
            }

            var player   = session.Player;
            long xpCap   = RollingLevelCapManager.GetCurrentXpCap();
            int  day     = RollingLevelCapManager.GetCurrentSeasonDay();
            int  levelCap = RollingLevelCapManager.GetCurrentLevelCap(xpCap);
            long totalXp = player.TotalExperience ?? 0;

            var sb = new System.Text.StringBuilder();
            sb.AppendLine("------- Season Status -------");
            sb.AppendLine($"  Day:          {day + 1}");
            sb.AppendLine($"  Level Cap:    {levelCap}");
            sb.AppendLine($"  XP Cap:       {xpCap:N0}");

            if (xpCap > 0)
            {
                double capPct = Math.Min(100.0, totalXp * 100.0 / xpCap);
                string capStatus = capPct >= 100.0 ? " [AT CAP]" : $" ({capPct:F1}%)";
                sb.AppendLine($"  To Cap:       {totalXp:N0} / {xpCap:N0}{capStatus}");
            }

            var timeUntil = RollingLevelCapManager.GetTimeUntilNextCapIncrease();
            if (timeUntil == TimeSpan.Zero)
                sb.AppendLine("  Next Advance: season cap is frozen");
            else
            {
                int totalMinutes = (int)Math.Round(timeUntil.TotalMinutes);
                sb.AppendLine($"  Next Advance: {totalMinutes / 60}h {totalMinutes % 60}m");
            }

            sb.AppendLine($"  XP Rate:      {PropertyManager.GetDouble("xp_modifier").Item:F2}x");

            if (PropertyManager.GetBool("catchup_xp_enabled").Item && xpCap > 0)
            {
                var catchUp = RollingLevelCapManager.GetCatchUpXpMultiplier(totalXp);
                sb.AppendLine(catchUp > 1.0 ? $"  Catch-Up:     {catchUp:F2}x" : "  Catch-Up:     none");
            }

            // Per-category budgets. Project the post-reset budgets if the cap has advanced since the
            // player's last XP award (the lazy reset in UpdateXpAndLevel hasn't fired yet).
            if (xpCap > 0)
            {
                bool pendingReset = player.CapPreviousXpCap != xpCap;
                long headroom = Math.Max(0L, xpCap - totalXp);

                long monMax = pendingReset ? (long)(headroom * PropertyManager.GetDouble("daily_monster_xp_category_ratio").Item)
                                           : (player.CapDailyMaxMonsterCat > 0 ? player.CapDailyMaxMonsterCat : (long)(xpCap * PropertyManager.GetDouble("daily_monster_xp_category_ratio").Item));
                long qstMax = pendingReset ? (long)(headroom * PropertyManager.GetDouble("daily_quest_xp_category_ratio").Item)
                                           : (player.CapDailyMaxQuestCat > 0 ? player.CapDailyMaxQuestCat : (long)(xpCap * PropertyManager.GetDouble("daily_quest_xp_category_ratio").Item));
                long pvpMax = pendingReset ? (long)(headroom * PropertyManager.GetDouble("daily_pvp_xp_category_ratio").Item)
                                           : (player.CapDailyMaxPvpCat > 0 ? player.CapDailyMaxPvpCat : (long)(xpCap * PropertyManager.GetDouble("daily_pvp_xp_category_ratio").Item));

                long monUsed = pendingReset ? 0 : player.CapMonsterXp;
                long qstUsed = pendingReset ? 0 : player.CapQuestXp;
                long pvpUsed = pendingReset ? 0 : player.CapPvpXp;

                sb.AppendLine($"  Monster:      {monUsed:N0} / {monMax:N0}{(monUsed >= monMax && monMax > 0 ? " [FULL]" : "")}");
                sb.AppendLine($"  Quest:        {qstUsed:N0} / {qstMax:N0}{(qstUsed >= qstMax && qstMax > 0 ? " [FULL]" : "")}");
                sb.AppendLine($"  PvP:          {pvpUsed:N0} / {pvpMax:N0}{(pvpUsed >= pvpMax && pvpMax > 0 ? " [FULL]" : "")}");
            }

            CommandHandlerHelper.WriteOutputInfo(session, sb.ToString(), ChatMessageType.Broadcast);
        }

        // season
        [CommandHandler("season", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Season leaderboards and Season Champion standings.",
            "status | top [category] | champion | stats [name]")]
        public static void HandleSeason(Session session, params string[] parameters)
        {
            var sub = parameters.Length > 0 ? parameters[0].ToLowerInvariant() : "status";

            if (sub == "status")
            {
                HandleSeasonStatus(session, parameters);
                return;
            }

            if (!CheckPlayerCommandRateLimit(session)) return;

            if (!Managers.PropertyManager.GetBool("season_leaderboard_enabled").Item)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "The season leaderboard is not enabled.");
                return;
            }

            var sb = new System.Text.StringBuilder();

            if (sub == "champion")
            {
                var board = Managers.SeasonLeaderboardManager.GetChampionLeaderboard(10);
                sb.AppendLine("------- Season Champion -------");
                if (board.Count == 0)
                    sb.AppendLine("  (no points awarded yet - the first milestone runs Sunday)");
                else
                    for (int i = 0; i < board.Count; i++)
                        sb.AppendLine($"  {i + 1,2}. {board[i].CharacterName,-24} {board[i].Points:N0} pts");
                var mine = Managers.SeasonLeaderboardManager.GetChampionPointsFor(session.Player.Character.Id);
                sb.AppendLine($"  You: {mine:N0} pts");
            }
            else if (sub == "stats")
            {
                var name = parameters.Length > 1 ? string.Join(" ", parameters.Skip(1)) : session.Player.Name;
                var target = PlayerManager.FindByName(name);
                if (target == null) { CommandHandlerHelper.WriteOutputInfo(session, $"Character '{name}' not found."); return; }
                sb.AppendLine($"------- Season Standings: {target.Name} -------");
                foreach (var cat in Managers.SeasonLeaderboardManager.AllCategories)
                {
                    bool weekly = Managers.SeasonLeaderboardManager.NonArenaCategories.Contains(cat);
                    var top = Managers.SeasonLeaderboardManager.GetTop(cat, weekly, 100);
                    var row = top.FirstOrDefault(r => r.CharacterId == target.Guid.Full);
                    var label = Managers.SeasonLeaderboardManager.GetCategoryDisplayName(cat);
                    sb.AppendLine(row != null ? $"  {label,-16} #{row.Rank} ({row.ScoreDisplay})" : $"  {label,-16} unranked");
                }
                sb.AppendLine($"  Season Champion   {Managers.SeasonLeaderboardManager.GetChampionPointsFor(target.Guid.Full):N0} pts");
            }
            else // "top" [category]
            {
                var catArg = parameters.Length > 1 ? Managers.SeasonLeaderboardManager.ResolveAlias(parameters[1]) : null;
                var cats = catArg != null ? new[] { catArg } : Managers.SeasonLeaderboardManager.AllCategories;
                foreach (var cat in cats)
                {
                    bool weekly = Managers.SeasonLeaderboardManager.NonArenaCategories.Contains(cat);
                    var top = Managers.SeasonLeaderboardManager.GetTop(cat, weekly, 10);
                    sb.AppendLine($"--- {Managers.SeasonLeaderboardManager.GetCategoryDisplayName(cat)}{(weekly ? " (this week)" : "")} ---");
                    if (top.Count == 0) sb.AppendLine("  (no data)");
                    foreach (var r in top)
                        sb.AppendLine($"  {r.Rank,2}. {r.CharacterName,-24} {r.ScoreDisplay}");
                }
            }

            CommandHandlerHelper.WriteOutputInfo(session, sb.ToString(), ChatMessageType.Broadcast);
        }

        private const int renameBaseCost = 200;
        private const int renameMaxCost = 20000;
        // buyrename <Current Name> <New Name>
        [CommandHandler("buyrename", AccessLevel.Player, CommandHandlerFlag.None, 1,
            "Purchase a character rename. The first rename is free, second rename costs 200 PK trophies, and the cost of the 3rd rename and above grows exponentially, capped at 20k.",
            "< New Name >")]
        public static void HandleBuyRename(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            if(parameters.Length < 1)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters: please provide a new character name. Usage: /BuyRename <NewCharacterName>", ChatMessageType.Broadcast);
                return;
            }

            int renameCost = CalculateRenameCost(session.Player.CharacterRenameCount);
            bool isFirstRenameUsed = session.Player.CharacterRenameCount > 0;
            var numPkTrophiesInInventory = session.Player.GetNumInventoryItemsOfWCID(1000002);
            if(isFirstRenameUsed && numPkTrophiesInInventory < renameCost)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Your character has previously been renamed {session.Player.CharacterRenameCount} times. Renaming your character costs {renameCost} PK trophies. You don't have enough PK trophies in your inventory to cover the cost.", ChatMessageType.Broadcast);
                return;
            }

            var newName = string.Join(" ", parameters).Trim();
            var oldName = session.Player.Name;            

            if (oldName.StartsWith("+"))
                oldName = oldName.Substring(1);
            if (newName.StartsWith("+"))
                newName = newName.Substring(1);

            newName = newName.First().ToString().ToUpper() + newName.Substring(1);

            //Verify the new name is not in the taboo table
            if (PropertyManager.GetBool("taboo_table").Item && DatManager.PortalDat.TabooTable.ContainsBadWord(newName.ToLowerInvariant()))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to rename your character to \"{newName}\" as that name is not allowed per the taboo table.", ChatMessageType.Broadcast);
                return;
            }

            if (ACE.Server.Entity.BannedNameWords.Contains(newName))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to rename your character to \"{newName}\" as that name is not allowed on this server.", ChatMessageType.Broadcast);
                return;
            }

            if (PropertyManager.GetBool("creature_name_check").Item && DatabaseManager.World.IsCreatureNameInWorldDatabase(newName))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to rename your character to \"{newName}\" as that name matches a creature name.", ChatMessageType.Broadcast);
                return;
            }

            //Verify the new name has only alpha characters, apostrophies or dashes, and isn't more than 32 characters
            if(newName.Length > 32)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to rename your character to \"{newName}\" as that name exceeds the maximum 32 character limit.", ChatMessageType.Broadcast);
                return;
            }

            var hasInvalidChars = false;
            var hasAtLeastOneLetter = false;
            foreach(Char c in newName)
            {
                if(!Char.IsLetter(c) && c != '\'' && c != '-' && c != ' ')
                {
                    hasInvalidChars = true;
                }

                if(Char.IsLetter(c))
                {
                    hasAtLeastOneLetter = true;
                }
            }

            if (hasInvalidChars || !hasAtLeastOneLetter)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to rename your character to \"{newName}\" as that name contains invalid characters for a player name.  Player names may only contain characters A-Z, spaces, apostrophes or dashes and must contain at least one A-Z character.", ChatMessageType.Broadcast);
                return;
            }

            var onlinePlayer = PlayerManager.GetOnlinePlayer(oldName);
            if (onlinePlayer != null)
            {
                DatabaseManager.Shard.IsCharacterNameAvailable(newName, isAvailable =>
                {
                    if (!isAvailable)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Error, a player named \"{newName}\" already exists.", ChatMessageType.Broadcast);
                        return;
                    }

                    //Check if the player has sufficient funds to purchase the rename
                    numPkTrophiesInInventory = session.Player.GetNumInventoryItemsOfWCID(1000002);
                    if (isFirstRenameUsed && numPkTrophiesInInventory < renameCost)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Your character has previously been renamed {session.Player.CharacterRenameCount} times. Renaming your character costs {renameCost} PK trophies. You don't have enough PK trophies in your inventory to cover the cost.", ChatMessageType.Broadcast);
                        return;
                    }
                    else
                    {
                        if (isFirstRenameUsed)
                        {
                            if (session.Player.TryConsumeFromInventoryWithNetworking(1000002, renameCost))
                            {
                                CommandHandlerHelper.WriteOutputInfo(session, $"{renameCost} PK trophies have been removed from your inventory", ChatMessageType.Broadcast);
                            }
                            else
                            {
                                CommandHandlerHelper.WriteOutputInfo(session, $"Error: failed consuming {renameCost} PK trophies from your inventory. Please try again or contact an admin for support.", ChatMessageType.Broadcast);

                                //Log this failure to the audit log
                                PlayerManager.BroadcastToAuditChannel(session.Player, $"Error: player {session.Player.Name} used /BuyRename command, and was verified to have enough PK trophies, but failed to consume the PK trophies with TryConsumeFromInventoryWithNetworking.");
                                return;
                            }                            
                        }                        
                    }

                    onlinePlayer.Character.Name = newName;
                    onlinePlayer.CharacterChangesDetected = true;
                    onlinePlayer.Name = newName;
                    onlinePlayer.CharacterRenameCount += 1;
                    onlinePlayer.SavePlayerToDatabase();

                    CommandHandlerHelper.WriteOutputInfo(session, $"Player named \"{oldName}\" renamed to \"{newName}\" successfully!", ChatMessageType.Broadcast);

                    PlayerManager.BroadcastToAuditChannel(session.Player, $"Player {oldName} used /BuyRename command to rename themselves to {newName} for a cost of {renameCost} PK Trophies.");

                    onlinePlayer.Session.LogOffPlayer();
                });
            }
        }

        private static int CalculateRenameCost(int renameCount)
        {
            return renameCount == 0 ? 0
                 : renameCount == 1 ? 200
                 : Math.Min((int)(renameBaseCost * Math.Pow(1.35, renameCount - 1)), renameMaxCost);
        }

        private const int titleBaseCost = 200;
        // buytitle <Current Name> <New Name>
        [CommandHandler("buytitle", AccessLevel.Player, CommandHandlerFlag.None, 1,
            "Purchase a custom title for your character for PK trophies",
            "< New Title >")]
        public static void HandleBuyTitle(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            if (parameters.Length < 1)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Invalid parameters: please provide a new character title. Usage: /BuyTitle <NewCharacterTitle>", ChatMessageType.Broadcast);
                return;
            }
            
            var numPkTrophiesInInventory = session.Player.GetNumInventoryItemsOfWCID(1000002);
            if (numPkTrophiesInInventory < titleBaseCost)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Buying a custom title for your character costs {titleBaseCost} PK trophies. You don't have enough PK trophies in your inventory to cover the cost.", ChatMessageType.Broadcast);
                return;
            }

            var newTitle = string.Join(" ", parameters).Trim();

            if (newTitle.StartsWith("+"))
                newTitle = newTitle.Substring(1);

            //Verify the new title is not in the taboo table
            if (PropertyManager.GetBool("taboo_table").Item && DatManager.PortalDat.TabooTable.ContainsBadWord(newTitle.ToLowerInvariant()))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to set your character title to \"{newTitle}\" as that name is not allowed per the taboo table.", ChatMessageType.Broadcast);
                return;
            }

            if (ACE.Server.Entity.BannedNameWords.Contains(newTitle))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to set your character title to \"{newTitle}\" as that title is not allowed on this server.", ChatMessageType.Broadcast);
                return;
            }            

            //Verify the new title has only alpha characters, apostrophies or dashes, and isn't more than 32 characters
            if (newTitle.Length > 32)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to set your character title to \"{newTitle}\" as that name exceeds the maximum 32 character limit.", ChatMessageType.Broadcast);
                return;
            }

            var hasInvalidChars = false;
            foreach (Char c in newTitle)
            {
                if (!Char.IsLetter(c) && c != '\'' && c != '-' && c != ' ')
                {
                    hasInvalidChars = true;
                }
            }

            if (hasInvalidChars)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"Error, unable to set your character title to \"{newTitle}\" as that name contains invalid characters for a player title.  Player titles may only contain characters A-Z, spaces, apostrophes or dashes.", ChatMessageType.Broadcast);
                return;
            }

            var onlinePlayer = session.Player;
            if (onlinePlayer != null)
            {
                //Check if the player has sufficient funds to purchase the rename
                numPkTrophiesInInventory = session.Player.GetNumInventoryItemsOfWCID(1000002);
                if (numPkTrophiesInInventory < titleBaseCost)
                {
                    CommandHandlerHelper.WriteOutputInfo(session, $"Buying a custom title for your character costs {titleBaseCost} PK trophies. You don't have enough PK trophies in your inventory to cover the cost.", ChatMessageType.Broadcast);
                    return;
                }
                else
                {                        
                    if (session.Player.TryConsumeFromInventoryWithNetworking(1000002, titleBaseCost))
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"{titleBaseCost} PK trophies have been removed from your inventory", ChatMessageType.Broadcast);                        
                        onlinePlayer.SetProperty(PropertyString.Template, newTitle);
                        onlinePlayer.RemoveProperty(PropertyInt.CharacterTitleId);
                        onlinePlayer.CharacterChangesDetected = true;
                        onlinePlayer.SavePlayerToDatabase();
                        CommandHandlerHelper.WriteOutputInfo(session, $"Your title has been changed to \"{newTitle}\" successfully!", ChatMessageType.Broadcast);
                    }
                    else
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Error: failed consuming {titleBaseCost} PK trophies from your inventory. Please try again or contact an admin for support.", ChatMessageType.Broadcast);

                        //Log this failure to the audit log
                        PlayerManager.BroadcastToAuditChannel(session.Player, $"Error: player {session.Player.Name} used /BuyTitle command, and was verified to have enough PK trophies, but failed to consume the PK trophies with TryConsumeFromInventoryWithNetworking.");
                        return;
                    }                        
                }                                     
            }
        }

        public static bool CheckPlayerCommandRateLimit(Session session, int limitSeconds = 3)
        {
            if (session == null)
                return false;

            if (session.Player.LastPlayerCommandTimestamp.HasValue && Time.GetDateTimeFromTimestamp(session.Player.LastPlayerCommandTimestamp.Value) > DateTime.UtcNow.AddSeconds(-1 * limitSeconds))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"To prevent abuse, you can only issue this player command every {limitSeconds} seconds. Please try again later.");
                return false;
            }
            else
            {
                session.Player.LastPlayerCommandTimestamp = Time.GetUnixTime(DateTime.UtcNow);
                return true;
            }
        }

        #region Town Control

        private static string _townOwnerMessageHeader = "Town Owners:\n";
        private static string _townOwnerRecordTemplate = "{0} is owned by {1}\n";

        [CommandHandler("town-owners", AccessLevel.Player, CommandHandlerFlag.None, 0,
            "Show owners of each town",
            "")]
        public static void HandleTownOwnersQuery(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            try
            {
                StringBuilder townOwnerMsg = new StringBuilder(_townOwnerMessageHeader);

                var townList = TownControl.Towns;

                foreach (var town in townList)
                {
                    string townOwner = string.Empty;

                    if (town.CurrentOwnerID.HasValue)
                    {
                        var monarch = PlayerManager.FindByGuid(town.CurrentOwnerID.Value);
                        townOwner = monarch.Name;
                    }
                    else
                    {
                        townOwner = "nobody";
                    }

                    townOwnerMsg.Append(String.Format(_townOwnerRecordTemplate, town.TownName, townOwner));
                }

                CommandHandlerHelper.WriteOutputInfo(session, townOwnerMsg.ToString(), ChatMessageType.Broadcast);
            }
            catch (Exception ex)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Server Error checking town owner list.  Pls report this to the admins with a timestamp of when it happened.", ChatMessageType.Broadcast);
                log.ErrorFormat("Error in PlayerCommands.HandleTownOwnersQuery. Ex: {0}", ex);
            }
        }


        [CommandHandler("town-control-respite", AccessLevel.Player, CommandHandlerFlag.None, 1,
            "Show the remaining respite time for a given town for your clan",
            "")]
        public static void HandleTownRespiteQuery(Session session, params string[] parameters)
        {
            if (!CheckPlayerCommandRateLimit(session))
                return;

            try
            {
                if (parameters != null && parameters.Length > 0)
                {
                    string townName = "";

                    foreach (string param in parameters)
                    {
                        townName = String.Concat(townName, param, " ");
                    }

                    townName = townName.Trim();

                    var townList = TownControl.Towns;

                    var town = townList.Find(x => x.TownName.Equals(townName, StringComparison.OrdinalIgnoreCase));
                    if (town == null)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"{townName} is not a valid town that is provisioned for Town Control", ChatMessageType.Broadcast);
                        return;
                    }

                    if (!session.Player.MonarchId.HasValue)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"You are not part of a valid allegiance, unable to check respite for {townName}", ChatMessageType.Broadcast);
                        return;
                    }

                    if (session.Player.MonarchId == town.CurrentOwnerID)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Your allegiance already owns {townName}", ChatMessageType.Broadcast);
                        return;
                    }

                    var latestTcEvent = TownControl.GetLatestTownControlEventByAttackingMonarchId(session.Player.MonarchId.Value, town.TownId);

                    if (latestTcEvent != null)
                    {
                        var respiteExpirationDate = latestTcEvent.EventStartDateTime?.AddSeconds(town.ConflictRespiteLength.HasValue ? town.ConflictRespiteLength.Value : 0);
                        if (respiteExpirationDate.HasValue && respiteExpirationDate.Value > DateTime.UtcNow)
                        {
                            TimeSpan timeLeft = respiteExpirationDate.Value - DateTime.UtcNow;
                            CommandHandlerHelper.WriteOutputInfo(session, $"Your clan can attack {townName} again in {timeLeft.TotalMinutes} minutes", ChatMessageType.Broadcast);
                            return;
                        }
                    }

                    CommandHandlerHelper.WriteOutputInfo(session, $"Your clan is not currently limited by a respite and can attack {townName} any time", ChatMessageType.Broadcast);
                    return;
                }
                else
                {
                    CommandHandlerHelper.WriteOutputInfo(session, "Invalid Parameters.  Expected Syntax: /town-control-respite TownName", ChatMessageType.Broadcast);
                    return;
                }
            }
            catch (Exception ex)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Server Error checking town respite timer.  Pls report this to the admins with a timestamp of when it happened.", ChatMessageType.Broadcast);
                log.ErrorFormat("Error in PlayerCommands.HandleTownRespiteQuery. Ex: {0}", ex);
            }
        }

        #endregion
        // JawnTide My Mule (ported from ClassicPvP feature/my-mule)
        // JawnTide Bank: account-wide bank (see Player_Bank.cs)
        [CommandHandler("bank", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Your account-wide bank: pyreals (coins and trade notes), PK Trophies, keys and luminance.",
            "/bank - your balances\n" +
            "/bank deposit - deposit all pyreal coins, PK Trophies and keys (not trade notes or luminance)\n" +
            "/bank deposit notes - deposit your trade notes (by pyreal value)\n" +
            "/bank deposit <currency> [amount] - e.g. /bank deposit trophies, /bank deposit pyreals 50000, /bank deposit luminance 1m\n" +
            "/bank withdraw <currency> <amount> [coins | notes <size>] - e.g. /bank withdraw pyreals 2m (250k trade notes plus coins), /bank withdraw pyreals 50k coins, /bank withdraw pyreals 500k notes 100k, /bank withdraw hera 2\n" +
            "/bank sales bank|coins - whether vendor sales pay into your bank or give you coins (the default)\n" +
            "/bank purchases auto|ask|off - when your pack is short at a vendor: pay the rest from the bank without asking (default), ask with a popup, or never use the bank\n" +
            "/bank send <currency> <amount> <character> - e.g. /bank send trophies 25 Some Name (logged; asks you to confirm)\n" +
            "/bank log [count] - your recent bank history\n" +
            "/b works the same as /bank (/b d, /b w, /b s). /top bank - the richest banks. /lhs, /lhr - luminance you sent / received (7 days)\n" +
            "Currencies: pyreals, trophies, luminance, darkbeat, hera, skeleton. Amounts take k/m/b (5k, 2.5m).\n" +
            "The bank is shared by every character on your account. It can't be used while PK tagged or in an arena.")]
        public static void HandleBank(Session session, params string[] parameters)
        {
            var player = session.Player;

            void Say(string text) => session.Network.EnqueueSend(new GameMessageSystemChat(text, ChatMessageType.Broadcast));

            void Help() => Say("Bank: /bank, /bank deposit [currency] [amount], /bank deposit notes, /bank withdraw <currency> <amount> [coins | notes <size>], /bank send <currency> <amount> <character>, /bank sales bank|coins, /bank purchases ask|auto|off, /bank log. " +
                "Currencies: pyreals, trophies, luminance, darkbeat, hera, skeleton.");

            if (parameters.Length == 0 || parameters[0].Equals("balance", StringComparison.OrdinalIgnoreCase) || parameters[0].Equals("b", StringComparison.OrdinalIgnoreCase))
            {
                player.BankShowBalance();
                return;
            }

            var verb = parameters[0].ToLowerInvariant();

            BankCurrency ParseCurrency(int index)
            {
                if (parameters.Length <= index)
                {
                    Help();
                    return null;
                }

                var currency = BankInfo.Find(parameters[index]);

                if (currency == null)
                    Say($"Unknown currency {parameters[index]}. Use pyreals, trophies, luminance, darkbeat, hera or skeleton.");

                return currency;
            }

            bool ParseAmount(int index, out long amount)
            {
                amount = 0;

                if (parameters.Length <= index)
                {
                    Help();
                    return false;
                }

                if (!BankInfo.TryParseAmount(parameters[index], out amount))
                {
                    Say($"{parameters[index]} isn't a valid amount.");
                    return false;
                }

                return true;
            }

            switch (verb)
            {
                case "deposit":
                case "d":
                {
                    if (parameters.Length == 1 || parameters[1].Equals("all", StringComparison.OrdinalIgnoreCase))
                    {
                        player.BankDepositAll();
                        return;
                    }

                    var what = parameters[1].ToLowerInvariant();
                    if (what == "notes" || what == "note" || what == "mmd" || what == "mmds" || what == "tradenotes")
                    {
                        player.BankDepositNotes();
                        return;
                    }

                    var currency = ParseCurrency(1);
                    if (currency == null)
                        return;

                    long? amount = null;

                    if (parameters.Length > 2)
                    {
                        if (!ParseAmount(2, out var a))
                            return;
                        amount = a;
                    }

                    player.BankDeposit(currency, amount);
                    return;
                }

                case "withdraw":
                case "w":
                {
                    var currency = ParseCurrency(1);
                    if (currency == null || !ParseAmount(2, out var amount))
                        return;

                    var coinsOnly = parameters.Length > 3 && parameters[3].StartsWith("coin", StringComparison.OrdinalIgnoreCase);
                    long noteValue = 0;

                    if (parameters.Length > 3 && parameters[3].StartsWith("note", StringComparison.OrdinalIgnoreCase))
                    {
                        if (parameters.Length < 5)
                        {
                            Say("Which note size? e.g. /bank withdraw pyreals 500k notes 100k");
                            return;
                        }

                        if (!ParseAmount(4, out noteValue))
                            return;
                    }

                    player.BankWithdraw(currency, amount, coinsOnly, noteValue);
                    return;
                }

                case "send":
                case "s":
                case "transfer":
                case "t":
                {
                    var currency = ParseCurrency(1);
                    if (currency == null || !ParseAmount(2, out var amount))
                        return;

                    if (parameters.Length < 4)
                    {
                        Say("Who to send it to? /bank send <currency> <amount> <character>");
                        return;
                    }

                    player.BankSend(currency, amount, string.Join(" ", parameters.Skip(3)));
                    return;
                }

                case "purchases":
                case "purchase":
                case "buy":
                {
                    if (parameters.Length < 2)
                    {
                        Say(player.BankPurchasesOff
                            ? "Vendors don't use your bank. /bank purchases ask (with a popup) or /bank purchases auto (no popup) turns it on."
                            : player.BankPurchasesAuto
                                ? "When your pack is short at a vendor, the rest is paid from your bank without asking (the default). /bank purchases ask for a popup, /bank purchases off: never."
                                : "When your pack is short at a vendor, you're asked whether to pay the rest from your bank. /bank purchases auto: no popup, /bank purchases off: never.");
                        return;
                    }

                    var choice = parameters[1].ToLowerInvariant();

                    if (choice == "auto" || choice == "always" || choice == "nopopup")
                        player.BankSetPurchases("auto");
                    else if (choice == "ask" || choice == "on" || choice == "yes" || choice == "popup")
                        player.BankSetPurchases("ask");
                    else if (choice == "off" || choice == "no" || choice == "never" || choice == "pack")
                        player.BankSetPurchases("off");
                    else
                        Say("Use /bank purchases ask, /bank purchases auto or /bank purchases off.");
                    return;
                }

                case "sales":
                case "sale":
                {
                    if (parameters.Length < 2)
                    {
                        Say(player.BankSalesToBank
                            ? "Vendor sales go into your bank. /bank sales coins pays you in coins again."
                            : "Vendor sales pay you in coins (the default). /bank sales bank sends them to your bank instead.");
                        return;
                    }

                    var choice = parameters[1].ToLowerInvariant();

                    if (choice.StartsWith("coin") || choice == "pack" || choice == "off")
                        player.BankSetSaleProceeds(true);
                    else if (choice == "bank" || choice == "on")
                        player.BankSetSaleProceeds(false);
                    else
                        Say("Use /bank sales bank or /bank sales coins.");
                    return;
                }

                case "log":
                case "history":
                {
                    var count = 10;

                    if (parameters.Length > 1 && (!int.TryParse(parameters[1], out count) || count < 1))
                        count = 10;

                    player.BankShowLog(Math.Min(count, 50));
                    return;
                }

                default:
                    Help();
                    return;
            }
        }

        // JawnTide Bank: look up any character's account bank and its recent history
        [CommandHandler("marketcheck", AccessLevel.Sentinel, CommandHandlerFlag.None, 1,
            "Shows a character's account marketplace listings and latest website requests.",
            "<character name>")]
        public static void HandleMarketCheck(Session session, params string[] parameters)
        {
            void Say(string text)
            {
                if (session?.Player != null)
                    session.Network.EnqueueSend(new GameMessageSystemChat(text, ChatMessageType.Broadcast));
                else
                    Console.WriteLine(text);
            }

            var name = string.Join(" ", parameters);
            var target = PlayerManager.FindByName(name);

            if (target?.Account == null)
            {
                Say($"No character named {name}.");
                return;
            }

            var accountId = target.Account.AccountId;
            var accountName = target.Account.AccountName;

            DatabaseManager.Shard.MarketEnqueue(() =>
            {
                var lines = DatabaseManager.Shard.BaseDatabase.MarketGetAccountActivity(accountId, 15);
                Say(lines == null ? "The market tables couldn't be read." : $"Market of account {accountName} ({accountId}), via {target.Name}:\n" + string.Join("\n", lines));
            });
        }

        [CommandHandler("bankcheck", AccessLevel.Sentinel, CommandHandlerFlag.None, 1,
            "Shows a character's account bank balances and the last 20 entries of its history.",
            "<character name>")]
        public static void HandleBankCheck(Session session, params string[] parameters)
        {
            void Say(string text)
            {
                if (session?.Player != null)
                    session.Network.EnqueueSend(new GameMessageSystemChat(text, ChatMessageType.Broadcast));
                else
                    Console.WriteLine(text);
            }

            var name = string.Join(" ", parameters);
            var target = PlayerManager.FindByName(name);

            if (target?.Account == null)
            {
                Say($"No character named {name}.");
                return;
            }

            var accountId = target.Account.AccountId;
            var accountName = target.Account.AccountName;

            DatabaseManager.Shard.GetAccountBank(accountId, balances =>
            {
                if (balances == null)
                {
                    Say("The bank couldn't be read.");
                    return;
                }

                var sb = new StringBuilder($"Bank of account {accountName} ({accountId}), via {target.Name}:");

                foreach (var currency in BankInfo.Currencies)
                {
                    balances.TryGetValue(currency.Code, out var amount);
                    sb.Append($"\n  {currency.Name}: {amount:N0}");
                }

                DatabaseManager.Shard.GetAccountBankLog(accountId, 20, rows =>
                {
                    if (rows != null)
                        foreach (var r in rows)
                            sb.Append($"\n  {r.time:yyyy-MM-dd HH:mm} {r.characterName}: {r.action} {r.amount:+#,0;-#,0} {BankInfo.ByCode(r.currency)?.Name ?? r.currency} (balance {r.balanceAfter:N0}){(r.otherCharacterName != null ? $" [{r.otherCharacterName}]" : "")}");

                    Say(sb.ToString());
                });
            });
        }

        private static void HandleMuleStorage(Player player, string[] args)
        {
            void Say(string text) => player.Session.Network.EnqueueSend(new GameMessageSystemChat(text, ChatMessageType.Broadcast));

            var accountId = player.Account.AccountId;
            var verb = args.Length > 0 ? args[0].ToLowerInvariant() : "list";
            var name = string.Join(" ", args.Skip(1)).Trim();

            if (!MuleGuests.Enabled && verb != "list")
            {
                Say("Mule guests are turned off right now.");
                return;
            }

            switch (verb)
            {
                case "list":
                    var guests = MuleGuests.List(accountId);
                    Say(guests.Count == 0
                        ? "Nobody else can use your mule. Add someone with /mule storage add NAME."
                        : $"Can use your mule while it's summoned ({guests.Count}/{MuleGuests.MaxGuests}): {string.Join(", ", guests.Select(g => g.name))}");
                    return;

                case "add":
                {
                    if (name.Length == 0) { Say("Usage: /mule storage add NAME"); return; }
                    var target = PlayerManager.FindByName(name);
                    if (target == null) { Say($"There's no character named {name}."); return; }
                    if (target.Account != null && target.Account.AccountId == accountId) { Say($"{target.Name} is on your own account and can already use your mule."); return; }
                    if (!MuleGuests.Add(accountId, target.Guid.Full, target.Name, player.Name)) { Say($"Your mule already has {MuleGuests.MaxGuests} guests. Remove one first."); return; }
                    Say($"{target.Name} can now use your mule while one of your characters has it summoned.");
                    log.Info($"[MULE] {player.Name} (account {accountId}) added mule guest {target.Name} (0x{target.Guid.Full:X8})");
                    return;
                }

                case "remove":
                {
                    if (name.Equals("-all", StringComparison.OrdinalIgnoreCase))
                    {
                        Say($"Removed {MuleGuests.Clear(accountId)} mule guests.");
                        return;
                    }
                    if (name.Length == 0) { Say("Usage: /mule storage remove NAME (or -all)"); return; }
                    var match = MuleGuests.List(accountId).FirstOrDefault(g => g.name.Equals(name, StringComparison.OrdinalIgnoreCase)
                        || g.name.TrimStart('+').Equals(name.TrimStart('+'), StringComparison.OrdinalIgnoreCase));
                    if (match.name == null || !MuleGuests.Remove(accountId, match.id)) { Say($"{name} isn't on your mule's guest list."); return; }
                    Say($"{match.name} can no longer use your mule.");
                    log.Info($"[MULE] {player.Name} (account {accountId}) removed mule guest {match.name}");
                    return;
                }

                default:
                    Say("Usage: /mule storage add NAME | /mule storage remove NAME | /mule storage remove -all | /mule storage list");
                    return;
            }
        }

        /// <summary>When each character last used /coords, so it can't be used to flood allegiance chat.</summary>
        private static readonly System.Collections.Concurrent.ConcurrentDictionary<uint, DateTime> lastCoordsPost = new System.Collections.Concurrent.ConcurrentDictionary<uint, DateTime>();
        private const double CoordsPostSeconds = 5;

        // JawnTide: /coords tells your allegiance where you are, as a line from you in allegiance chat
        [CommandHandler("coords", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Posts your map coordinates in allegiance chat.",
            "Says where you are in allegiance chat (/a), as a line from you. In a dungeon, where there are no map coordinates, it says so.")]
        public static void HandleCoords(Session session, params string[] parameters)
        {
            var player = session.Player;
            if (player?.Location == null)
                return;

            void Say(string text) => session.Network.EnqueueSend(new GameMessageSystemChat(text, ChatMessageType.Broadcast));

            var coords = player.Location.GetMapCoordStr();
            var where = coords != null ? $"I am at {coords}" : "I am in a dungeon (no map coordinates here)";

            var now = DateTime.UtcNow;
            if (lastCoordsPost.TryGetValue(player.Guid.Full, out var last) && (now - last).TotalSeconds < CoordsPostSeconds)
            {
                Say($"You can post your coordinates once every {CoordsPostSeconds:0} seconds.");
                return;
            }

            var refused = ACE.Server.Network.Handlers.TurbineChatHandler.SayInAllegianceChat(player, where);
            if (refused == null)
            {
                lastCoordsPost[player.Guid.Full] = now;
                return;
            }

            // not posted: they still get the answer themselves
            Say(coords != null ? $"You are at {coords}. Not posted: {refused}." : $"You are in a dungeon (no map coordinates here). Not posted: {refused}.");
        }

        [CommandHandler("mule", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 0,
            "Grants you a My Mule summon gem, or searches your mule storage for items matching a spell regex.",
            "search <filters and/or pattern> - e.g. /mule search skill:2h wield:420 (/mule search help lists the filter words)\n" +
            "suit <code> [take] - shows only the items of a suit you saved on the website's Suit Builder; take moves them all into your pack\n" +
            "purge <filter> - deletes many mule items at once, e.g. /mule purge type:shield al<200 (shows the matches first; /mule purge confirm deletes them)\n" +
            "storage add <name> | storage remove <name> | storage remove -all | storage list - who else may use your mule while it's summoned\n" +
            "Searches your open mule window for items whose spells match <pattern>, a .NET regular expression matched case-insensitively against the item's spell names. That mule's buy window is filtered down to just the matches. Run with no pattern (\"/mule search\"), or just double-click the mule to reopen it, to clear the filter and go back to the normal listing.\n" +
            "Examples: \"/mule search legendary.*legendary\" (double legendary gear), \"/mule search legendary (frost|flame|acid)\" (any of several cantrips), \"/mule search legendary frost.*legendary acid\" (both cantrips present).\n" +
            "\"/mule page N\" shows page N when the mule holds more items than one window lists.\n" +
            "\"/mule take N filter\" takes up to N matching items straight into your pack, e.g. /mule take 50 type:salvage material:iron (the filter is the same as /mule search).\n" +
            "\"/mule comps on\" shows only spell components (tapers, scarabs...), for restocking metas; \"/mule comps off\" shows everything again.\n" +
            "With no parameters, grants a My Mule summon gem if you don't already have one.")]
        public static void HandleMule(Session session, params string[] parameters)
        {
            var player = session.Player;

            if (parameters.Length > 0 && parameters[0].Equals("search", StringComparison.OrdinalIgnoreCase))
            {
                var pattern = string.Join(" ", parameters.Skip(1));
                player.SearchMuleInventory(pattern);
                return;
            }

            // JawnTide: /mule comps on shows only spell components (for metas that restock from the mule); /mule comps off goes back
            if (parameters.Length > 0 && (parameters[0].Equals("comps", StringComparison.OrdinalIgnoreCase) || parameters[0].Equals("comp", StringComparison.OrdinalIgnoreCase)))
            {
                var arg = parameters.Length > 1 ? parameters[1] : "";
                if (arg.Equals("on", StringComparison.OrdinalIgnoreCase))
                    player.ShowMuleComps(true);
                else if (arg.Equals("off", StringComparison.OrdinalIgnoreCase))
                    player.ShowMuleComps(false);
                else
                    session.Network.EnqueueSend(new GameMessageSystemChat("Usage: /mule comps on (show only spell components in the open mule) or /mule comps off (show everything).", ChatMessageType.Broadcast));
                return;
            }

            // JawnTide: the mule window lists mule_window_max_items at a time; /mule page N shows another page
            if (parameters.Length > 0 && parameters[0].Equals("page", StringComparison.OrdinalIgnoreCase))
            {
                player.ShowMulePage(parameters.Length > 1 ? parameters[1] : "");
                return;
            }

            // JawnTide: delete many mule items at once (preview first, then /mule purge confirm)
            if (parameters.Length > 0 && parameters[0].Equals("take", StringComparison.OrdinalIgnoreCase))
            {
                player.MuleTake(string.Join(" ", parameters.Skip(1)));
                return;
            }

            if (parameters.Length > 0 && parameters[0].Equals("purge", StringComparison.OrdinalIgnoreCase))
            {
                player.MulePurge(string.Join(" ", parameters.Skip(1)));
                return;
            }

            // JawnTide Suit Builder: filter the open mule window to a suit saved on the website
            if (parameters.Length > 0 && parameters[0].Equals("suit", StringComparison.OrdinalIgnoreCase))
            {
                // /mule suit CODE [take], or /mule suit take CODE
                var rest = parameters.Skip(1).ToList();
                var take = rest.RemoveAll(x => x.Equals("take", StringComparison.OrdinalIgnoreCase)) > 0;
                player.ShowMuleSuit(rest.FirstOrDefault() ?? "", take);
                return;
            }

            // JawnTide: mule guests, like house storage guests: /mule storage add|remove NAME, /mule storage remove -all, /mule storage list
            if (parameters.Length > 0 && (parameters[0].Equals("storage", StringComparison.OrdinalIgnoreCase) || parameters[0].Equals("guest", StringComparison.OrdinalIgnoreCase)))
            {
                HandleMuleStorage(player, parameters.Skip(1).ToArray());
                return;
            }

            if (player.GetNumInventoryItemsOfWCID(MuleInfo.GemWeenieClassId) > 0)
            {
                player.Session.Network.EnqueueSend(new GameMessageSystemChat("You already have your My Mule gem.", ChatMessageType.Broadcast));
                return;
            }

            var gem = ACE.Server.Factories.WorldObjectFactory.CreateNewWorldObject(MuleInfo.GemWeenieClassId);

            if (gem == null)
            {
                log.Error($"[MULE] /mule: couldn't create gem weenie {MuleInfo.GemWeenieClassId} for {player.Name}");
                return;
            }

            if (player.TryCreateInInventoryWithNetworking(gem, out _))
                player.Session.Network.EnqueueSend(new GameMessageSystemChat("You receive your My Mule gem.", ChatMessageType.Broadcast));
            else
                gem.Destroy();
        }


}
}
