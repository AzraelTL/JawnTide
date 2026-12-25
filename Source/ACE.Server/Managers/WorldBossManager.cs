using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

using log4net;

using ACE.Common;
using ACE.Database;
using ACE.Database.Models.Shard;
using ACE.Entity;
using ACE.Entity.Enum;
using ACE.Entity.Enum.Properties;
using ACE.Server.Network.Enum;
using ACE.Server.Network.GameEvent.Events;
using ACE.Server.Network.GameMessages;
using ACE.Server.Network.GameMessages.Messages;
using ACE.Server.WorldObjects;

using Biota = ACE.Entity.Models.Biota;
using ACE.Database.Models.Log;
using ACE.Server.Network.GameAction.Actions;
using ACE.Server.Entity.Chess;
using System.Runtime.CompilerServices;
using System.Net.NetworkInformation;
using ACE.Server.Entity.Actions;
using Microsoft.Extensions.Logging;
using ACE.Server.Entity;
using ACE.Server.Entity.WorldBoss;
using ACE.Server.Factories;
using ACE.Server.Network.Handlers;
using ACE.Database.Models.TownControl;

namespace ACE.Server.Managers
{
    public static class WorldBossManager
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);
        private static DateTime LastTickDateTime = DateTime.MinValue;
        private static DateTime? nextBossSpawnTime = null;
        private static WorldBoss activeWorldBoss = null;

        public static void Initialize()
        {
            
        }

        
        public static void Tick()
        {
            if (DateTime.Now.AddSeconds(-5) < LastTickDateTime)
                return;

            try
            {
                // JawnTide: three groups, each with its own switch (disable_world_bosses, disable_low_level_world_bosses and
                // disable_mid_level_world_bosses); the manager runs while any is on and only spawns from the groups that are on
                bool isWorldBossesDisabled = PropertyManager.GetBool("disable_world_bosses").Item && PropertyManager.GetBool("disable_low_level_world_bosses").Item
                    && PropertyManager.GetBool("disable_mid_level_world_bosses").Item;
                if (isWorldBossesDisabled)
                {
                    LastTickDateTime = DateTime.Now;
                    return;
                }

                if (!nextBossSpawnTime.HasValue)
                {
                    nextBossSpawnTime = RollNextSpawnTime(0, 2);
                }

                //if there's no active boss, and the next spawn time is in the past, spawn a boss
                if (activeWorldBoss == null && DateTime.Now > nextBossSpawnTime)
                {
                    SpawnNewWorldBoss();
                    nextBossSpawnTime = RollNextSpawnTime(3, 11);
                    LastTickDateTime = DateTime.Now;
                    return;
                }

                if (activeWorldBoss != null && activeWorldBoss.BossWorldObject != null)
                {
                    //For indoor bosses make them take zero dmg if more than one allegiance is on the landblock                
                    if (activeWorldBoss.IndoorLocation != null)
                    {
                        var bossLandblock = activeWorldBoss.BossWorldObject.CurrentLandblock ?? LandblockManager.GetLandblock(activeWorldBoss.IndoorLocation.LandblockId, activeWorldBoss.InstanceVariation, false, !activeWorldBoss.InstanceVariation.HasValue);
                        var playersOnLandblock = bossLandblock?.GetCurrentLandblockPlayers() ?? new List<Player>();
                        uint? firstAllegId = null;
                        bool hasMultipleAllegiances = false;
                        bool isBossInvincible = activeWorldBoss?.BossWorldObject?.Invincible ?? false;

                        foreach (var player in playersOnLandblock)
                        {
                            if (player.IsAdmin)
                                continue;

                            if (firstAllegId.HasValue && firstAllegId.Value != (player?.Allegiance?.MonarchId ?? 0))
                            {
                                hasMultipleAllegiances = true;
                                break;
                            }
                            else
                            {
                                firstAllegId = player?.Allegiance?.MonarchId ?? player?.Character.Id ?? 0;
                            }
                        }

                        if (hasMultipleAllegiances && !isBossInvincible)
                        {
                            bossLandblock.EnqueueBroadcast(null, false, null, null, new GameMessageSystemChat($"Human challengers have arrived to the battle! This pitiful infighting amongst humans has driven {activeWorldBoss.Name} to become invulnerable. Fight valiantly until only one allegiance remains before you may once again join battle with the mighty {activeWorldBoss.Name}.", ChatMessageType.Broadcast));
                            activeWorldBoss.BossWorldObject.SetProperty(PropertyBool.Invincible, true);
                        }
                        else if (!hasMultipleAllegiances && isBossInvincible)
                        {
                            bossLandblock.EnqueueBroadcast(null, false, null, null, new GameMessageSystemChat($"The pitiful display of humans struggling against themselves seems to have ended now that only one allegiance remains.  {activeWorldBoss.Name} has become vulnerable to human attacks once again!", ChatMessageType.Broadcast));
                            activeWorldBoss.BossWorldObject.SetProperty(PropertyBool.Invincible, false);
                        }

                        if (isBossInvincible && DateTime.Now.AddSeconds(-60) < LastTickDateTime)
                        {
                            bossLandblock.EnqueueBroadcast(null, false, null, null, new GameMessageSystemChat($"{activeWorldBoss.Name} is currently feeding off of human conflict and has become invincible. The humans must finish their conflict with only one allegiance remaining.", ChatMessageType.Broadcast));
                        }
                    }
                }

                //If the world boss has been active for over 4 hours, something went wrong, destroy it and spawn a new one
                if(activeWorldBoss != null && activeWorldBoss.SpawnTime < DateTime.Now.AddHours(-4))
                {
                    log.WarnFormat("Active World Boss is more than 4 hours old. Something is wrong, destroying boss and allowing new to spawn.");
                    activeWorldBoss = null;
                    nextBossSpawnTime = RollNextSpawnTime(0, 2);
                }
            }
            catch(Exception ex)
            {
                log.ErrorFormat("Exception in WorldBossManager.Tick. Ex: {0}", ex);
            }

            LastTickDateTime = DateTime.Now;
        }

        private static DateTime RollNextSpawnTime(int minHrs, int maxHrs)
        {            
            var hr = ThreadSafeRandom.Next(minHrs, maxHrs);
            var min = ThreadSafeRandom.Next(0, 59);
            var result = DateTime.Now.AddHours(hr).AddMinutes(min);
            if(result.Hour > 3 && result.Hour < 11)
            {
                hr = ThreadSafeRandom.Next(11, 15);
                result = new DateTime(result.Year, result.Month, result.Day, hr, min, 0);
            }

            return result;
        }

        public static void SpawnNewWorldBoss(WorldBoss boss = null)
        {
            //Get a random boss to spawn, and get a random spawn location
            if(boss == null)
                boss = WorldBosses.GetRandomWorldBoss();

            var spawnLoc = boss.RollRandomSpawnLocation();
            boss.Location = spawnLoc.Value;
            boss.AllegianceEntries = new Dictionary<uint, uint>();

            // JawnTide: a new boss means every earlier idol is obsolete, whichever boss it belonged to
            RemoveOldIdols(null, null);

            //Spawn the boss
            var bossWeenie = DatabaseManager.World.GetCachedWeenie(boss.WeenieID);            
            if (boss.StatueWeenieId.HasValue && boss.IndoorLocation != null)
            {
                var statueWeenie = DatabaseManager.World.GetCachedWeenie(boss.StatueWeenieId.Value);

                //Perma load the landblock for the statue location
                var statueLandblockID = new LandblockId(spawnLoc.Key << 16);
                var statueLandblock = LandblockManager.GetLandblock(statueLandblockID, false, true);

                // JawnTide: one idol per event, never an older one beside it
                RemoveOldIdols(statueLandblock, boss.StatueWeenieId);

                //Create statue in world
                var statueWorldObj = WorldObjectFactory.CreateNewWorldObject(statueWeenie);
                statueWorldObj.Location = spawnLoc.Value;
                statueWorldObj.CurrentLandblock = statueLandblock;
                statueWorldObj.TimeToRot = -1;
                statueWorldObj.Lifespan = 14370;
                statueWorldObj.EnterWorld();

                boss.StatueWorldObject = statueWorldObj;
                log.Info($"[WORLDBOSS] {boss.Name}: idol {statueWorldObj.Name} (0x{statueWorldObj.Guid}) placed at {spawnLoc.Value.ToLOCString()}");

                // JawnTide instancing: an instanced boss gets a fresh private copy of its lair (kept loaded while it's up, see IsBossInstance)
                boss.InstanceVariation = boss.InstanceContent.HasValue ? InstanceManager.CreateInstance(boss.InstanceContent.Value, $"{boss.Name} world boss") : (int?)null;

                //Perma load the landblock for the boss location (the normal world one; an instance stays loaded while the boss is up)
                // (IndoorLocation already holds the cell; shifting it would point at the wrong landblock)
                var bossLandblockID = new LandblockId(boss.IndoorLocation.Landblock << 16);
                var bossLandblock = LandblockManager.GetLandblock(bossLandblockID, boss.InstanceVariation, false, !boss.InstanceVariation.HasValue);

                //Create boss in world
                var bossWorldObj = WorldObjectFactory.CreateNewWorldObject(bossWeenie);
                bossWorldObj.Location = boss.BossLocation;
                bossWorldObj.CurrentLandblock = bossLandblock;
                bossWorldObj.TimeToRot = -1;
                bossWorldObj.Lifespan = 14400;
                if (bossWorldObj.EnterWorld())
                {
                    boss.BossWorldObject = bossWorldObj;
                    boss.SpawnTime = DateTime.Now;
                    log.Info($"[WORLDBOSS] {boss.Name} (0x{bossWorldObj.Guid}) spawned in {(boss.InstanceVariation.HasValue ? $"instance {boss.InstanceVariation} of" : "the normal world copy of")} 0x{boss.IndoorLocation.Landblock:X4}");
                }
                else
                {
                    log.ErrorFormat("World Boss failed to enter world. Boss = {0}, Location = {1}", boss.Name, spawnLoc.Value.ToLOCString());
                    activeWorldBoss = null;
                    // no boss, so no idol either: it would lead nowhere
                    if (boss.StatueWorldObject != null && !boss.StatueWorldObject.IsDestroyed)
                        boss.StatueWorldObject.DeleteObject();
                    boss.StatueWorldObject = null;
                    return;
                }

                //Add indoor landblock as whitelisted for ratings
                Whitelist.AddLandblockToRatingsWhitelist(boss.IndoorLocation.LandblockId.Raw);
            }
            else
            {
                //Perma load the landblock for the spawn location
                var landblockID = new LandblockId(spawnLoc.Key << 16);
                var landblock = LandblockManager.GetLandblock(landblockID, false, true);

                var bossWorldObj = WorldObjectFactory.CreateNewWorldObject(bossWeenie);
                bossWorldObj.Location = spawnLoc.Value;
                bossWorldObj.CurrentLandblock = landblock;
                if (bossWorldObj.EnterWorld())
                {
                    boss.BossWorldObject = bossWorldObj;
                    boss.SpawnTime = DateTime.Now;
                }
                else
                {
                    log.ErrorFormat("World Boss failed to enter world. Boss = {0}, Location = {1}", boss.Name, spawnLoc.Value.ToLOCString());
                    activeWorldBoss = null;
                    return;
                }

                //Add landblock as whitelisted for ratings
                Whitelist.AddLandblockToRatingsWhitelist(spawnLoc.Key);
            }

            //Send global message
            PlayerManager.BroadcastToAll(new GameMessageSystemChat(boss.SpawnMsg, ChatMessageType.Broadcast));

            // JawnTide: hint which kind of town (Aluvian, Sho, Gharu'ndim, or the Town Network's south wing) the boss spawned at;
            // town bosses only, not the indoor bosses with a statue (Aerbax, Tusker Queen)
            var isIndoorBoss = boss.StatueWeenieId.HasValue && boss.IndoorLocation != null;
            var regionHint = isIndoorBoss ? null : WorldBosses.GetSpawnRegionHint(boss);
            if (regionHint != null)
                PlayerManager.BroadcastToAll(new GameMessageSystemChat(regionHint, ChatMessageType.Broadcast));

            //Send global to webhook
            try
            {
                var webhookUrl = PropertyManager.GetString("world_boss_webhook").Item;
                if (!string.IsNullOrEmpty(webhookUrl))
                {
                    _ = TurbineChatHandler.SendWebhookedChat("World Boss", regionHint != null ? $"{boss.SpawnMsg}\n{regionHint}" : boss.SpawnMsg, webhookUrl, "Global");
                }
            }
            catch (Exception ex)
            {
                log.ErrorFormat("Failed sending World Boss global message to webhook. Ex:{0}", ex);
            }

            activeWorldBoss = boss;
        }

        /// <summary>
        /// JawnTide instancing: when this is the active instanced boss's statue teleporting someone into the lair,
        /// the copy to use; otherwise null (every other way into that landblock is the normal world)
        /// </summary>
        /// <remarks>
        /// An idol is known by what it is (the idol weenie of a boss whose lair is a private copy), not by which
        /// object it is: any idol of the boss that is up leads into that boss's copy. isBossIdol is true for every
        /// such idol; when it is true and the result is null, no event is running for it (why says what is missing)
        /// and the caller must NOT teleport - an idol never sends anyone into the normal world copy of the lair.
        /// </remarks>
        public static int? GetStatueInstanceRoute(WorldObject source, uint landblock, out bool isBossIdol, out string why)
        {
            isBossIdol = false;
            why = null;

            if (source == null)
                return null;

            var idolOf = WorldBosses.WorldBossMap.Values.FirstOrDefault(b => b.InstanceContent.HasValue && b.StatueWeenieId.HasValue
                && b.StatueWeenieId.Value == source.WeenieClassId && b.IndoorLocation != null && b.IndoorLocation.Landblock == landblock);
            if (idolOf == null)
                return null;

            isBossIdol = true;

            var wb = activeWorldBoss;
            if (wb == null)
                why = "no world boss is active";
            else if (wb != idolOf)
                why = $"the active world boss is {wb.Name}";
            else if (!wb.InstanceVariation.HasValue)
                why = "the event has no copy of the lair";
            else if (wb.BossWorldObject == null || wb.BossWorldObject.IsDestroyed)
                why = "the boss is no longer in the world";
            else
                return wb.InstanceVariation;

            return null;
        }

        /// <summary>
        /// JawnTide: before a boss is spawned, every idol left from an earlier spawn goes: the ones the bosses still
        /// point at, and any other object of an idol's kind standing in the landblock the new idol will use.
        /// </summary>
        private static void RemoveOldIdols(Landblock statueLandblock, uint? statueWeenieId)
        {
            foreach (var b in WorldBosses.WorldBossMap.Values)
            {
                var old = b.StatueWorldObject;
                b.StatueWorldObject = null;

                if (old != null && !old.IsDestroyed)
                {
                    log.Info($"[WORLDBOSS] Removing the earlier {old.Name} (0x{old.Guid}) before a new world boss spawns");
                    old.DeleteObject();
                }
            }

            if (statueLandblock == null || !statueWeenieId.HasValue)
                return;

            foreach (var wo in statueLandblock.GetAllWorldObjectsForDiagnostics().Where(o => o.WeenieClassId == statueWeenieId.Value && !o.IsDestroyed).ToList())
            {
                log.Info($"[WORLDBOSS] Removing a stray {wo.Name} (0x{wo.Guid}) before a new world boss spawns");
                wo.DeleteObject();
            }
        }

        /// <summary>
        /// JawnTide instancing: the copy of this landblock the active boss is fighting in right now, or null when no
        /// instanced boss is up there
        /// </summary>
        public static int? GetLiveBossInstance(uint landblock, out string bossName)
        {
            var wb = activeWorldBoss;
            bossName = wb?.Name;

            if (wb == null || !wb.InstanceVariation.HasValue || wb.IndoorLocation == null || wb.IndoorLocation.Landblock != landblock)
                return null;

            if (wb.BossWorldObject == null || wb.BossWorldObject.IsDestroyed)
                return null;

            return wb.InstanceVariation;
        }

        /// <summary>
        /// JawnTide instancing: is this the copy of the boss that's up right now? (it stays loaded while the boss lives)
        /// </summary>
        public static bool IsBossInstance(int variation)
        {
            var wb = activeWorldBoss;
            return wb != null && wb.InstanceVariation == variation && wb.BossWorldObject != null && !wb.BossWorldObject.IsDestroyed;
        }

        /// <summary>
        /// JawnTide instancing: does this landblock host an instanced boss? Its normal world copy is ordinary content.
        /// </summary>
        public static bool IsInstancedBossLandblock(uint landblock)
        {
            return WorldBosses.WorldBossMap.Values.Any(b => b.InstanceContent.HasValue && b.IndoorLocation != null && b.IndoorLocation.Landblock == landblock);
        }

        public static WorldBoss GetActiveWorldBoss()
        {
            return activeWorldBoss;            
        }

        public static DateTime? GetNextSpawnTime()
        {
            return nextBossSpawnTime;
        }

        public static void HandleBossDeath()
        {
            activeWorldBoss = null;

            // a new kill: every IP may claim world_boss_tokens_per_ip tokens again
            lock (tokenClaimsLock)
                tokenClaimsByIp.Clear();
        }

        // JawnTide: world boss tokens (the Claw, Blood, Cloak, Fang, Knucklebone, Shroud) picked up from the ground,
        // per IP address, since the last world boss died. Keyed by item so picking the same token up again doesn't count twice.
        private static readonly object tokenClaimsLock = new object();
        private static readonly Dictionary<string, HashSet<uint>> tokenClaimsByIp = new Dictionary<string, HashSet<uint>>();

        /// <summary>
        /// JawnTide: true if this IP may pick up this token. world_boss_tokens_per_ip (default 2, 0 = no limit) tokens per IP per kill.
        /// </summary>
        public static bool CanClaimToken(string ip, uint itemGuid, out long limit)
        {
            limit = PropertyManager.GetLong("world_boss_tokens_per_ip").Item;
            if (limit <= 0 || string.IsNullOrEmpty(ip))
                return true;

            lock (tokenClaimsLock)
            {
                if (!tokenClaimsByIp.TryGetValue(ip, out var claimed))
                    return true;
                return claimed.Contains(itemGuid) || claimed.Count < limit;
            }
        }

        public static void RecordTokenClaim(string ip, uint itemGuid)
        {
            if (string.IsNullOrEmpty(ip))
                return;

            lock (tokenClaimsLock)
            {
                if (!tokenClaimsByIp.TryGetValue(ip, out var claimed))
                    tokenClaimsByIp[ip] = claimed = new HashSet<uint>();
                claimed.Add(itemGuid);
            }
        }
    }
}
