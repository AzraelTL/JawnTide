using System;
using System.Collections.Generic;
using System.Linq;

using log4net;

using ACE.Database.Models.Log;
using ACE.Entity;
using ACE.Server.Managers;
using ACE.Server.WorldObjects;

namespace ACE.Server.Entity
{
    /// <summary>
    /// JawnTide: keeps farmed players out of the PK quest credit pool.
    ///
    /// Open-world PK kills (pk_farm_guard):
    ///  - A victim who has already died to quest-eligible PK kills pk_farm_deaths_limit times in pk_farm_deaths_hours,
    ///    or pk_farm_burst_limit times in pk_farm_burst_minutes, is "farmed out": killing them gives nobody PK quest
    ///    credit until old deaths leave the window. Deaths are counted for the character, its account and its address
    ///    together, so swapping to another character on the same account or connection doesn't start a fresh count.
    ///  - The same killer (account or address) earns PK quest credit from the same victim (account or address) at most
    ///    pk_farm_pair_limit times in pk_farm_pair_hours.
    ///  - Staff can block a character by hand (always farmed out) or exempt one (never farmed out): /pkfarm.
    /// Only PK quest credit is withheld; the kill itself, its message, the leaderboard and trophies are not touched.
    ///
    /// Arena 1v1 (arena_1v1_min_damage, arena_1v1_pair_limit), used by ArenaLocation.IsPlayerRewardEligible:
    ///  - a player who did not win and dealt less than arena_1v1_min_damage damage gets no rewards or PK quest progress
    ///  - the same two players (accounts or addresses) are rewarded for at most arena_1v1_pair_limit matches against
    ///    each other in arena_1v1_pair_hours.
    ///
    /// Counts are kept in memory. Open-world deaths are read back from the PK kill log the first time they are needed
    /// after a restart; pair counts and arena counts start again at a restart.
    /// </summary>
    public static class PkFarmGuard
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        private static readonly object sync = new object();

        /// <summary>Quest-eligible PK deaths per victim key ("c:character", "a:account", "i:address")</summary>
        private static readonly Dictionary<string, List<DateTime>> deaths = new Dictionary<string, List<DateTime>>();

        /// <summary>PK quest credits per "killer key|victim key"</summary>
        private static readonly Dictionary<string, List<DateTime>> pairCredits = new Dictionary<string, List<DateTime>>();

        /// <summary>Rewarded arena 1v1 matches per "player key|opponent key", with the match each one came from</summary>
        private static readonly Dictionary<string, List<(DateTime when, uint eventId)>> arenaPairs = new Dictionary<string, List<(DateTime, uint)>>();

        private static bool seeded;

        public enum Verdict
        {
            Credit,
            VictimFarmedOut,
            VictimBlocked,
            PairLimit,
        }

        private static string Address(Player player)
        {
            return player?.Session?.EndPointC2S?.Address?.ToString();
        }

        private static List<string> Keys(uint characterId, uint? accountId, string address, bool character)
        {
            var keys = new List<string>(3);
            if (character)
                keys.Add("c:" + characterId);
            if (accountId.HasValue)
                keys.Add("a:" + accountId.Value);
            if (!string.IsNullOrEmpty(address))
                keys.Add("i:" + address);
            return keys;
        }

        private static HashSet<uint> IdList(string setting)
        {
            var ids = new HashSet<uint>();
            foreach (var part in (PropertyManager.GetString(setting).Item ?? "").Split(new[] { ',', ' ', ';' }, StringSplitOptions.RemoveEmptyEntries))
            {
                if (uint.TryParse(part, out var id))
                    ids.Add(id);
            }
            return ids;
        }

        public static bool IsBlocked(uint characterId) => IdList("pk_farm_blocked").Contains(characterId);

        public static bool IsExempt(uint characterId) => IdList("pk_farm_exempt").Contains(characterId);

        private static int CountSince(Dictionary<string, List<DateTime>> table, string key, DateTime since)
        {
            if (!table.TryGetValue(key, out var list))
                return 0;

            var count = 0;
            foreach (var when in list)
            {
                if (when >= since)
                    count++;
            }
            return count;
        }

        private static void Add(Dictionary<string, List<DateTime>> table, string key, DateTime when, DateTime keepSince)
        {
            if (!table.TryGetValue(key, out var list))
                table[key] = list = new List<DateTime>();

            list.RemoveAll(t => t < keepSince);
            list.Add(when);
        }

        /// <summary>
        /// Reads the open-world PK deaths of the last pk_farm_deaths_hours back from the kill log, once after a restart.
        /// Only kills between two different monarchies are taken (the log doesn't say which kills were quest-eligible).
        /// </summary>
        private static void SeedFromKillLog(DateTime now, double hours)
        {
            if (seeded)
                return;
            seeded = true;

            try
            {
                var since = DateTime.Now.AddHours(-hours);     // the log stores local time
                List<PKKill> kills;

                using (var context = new LogDbContext())
                {
                    kills = context.PKKills
                        .Where(k => k.KillDateTime >= since && (k.KillerArenaPlayerID == null || k.KillerArenaPlayerID == 0)
                            && k.KillerMonarchId != null && k.VictimMonarchId != null && k.KillerMonarchId != k.VictimMonarchId)
                        .ToList();
                }

                var keepSince = now.AddHours(-hours);

                foreach (var kill in kills)
                {
                    var when = now - (DateTime.Now - kill.KillDateTime);
                    var account = PlayerManager.FindByGuid(kill.VictimId)?.Account?.AccountId;

                    foreach (var key in Keys(kill.VictimId, account, null, true))
                        Add(deaths, key, when, keepSince);
                }

                log.Info($"[PKFARM] read {kills.Count} recent PK deaths back from the kill log");
            }
            catch (Exception ex)
            {
                log.Error($"[PKFARM] couldn't read the kill log; counting from now on: {ex.Message}");
            }
        }

        /// <summary>
        /// Called for an open-world PK kill that would otherwise give PK quest credit. Says whether it does, and counts
        /// the death (and, when credit is given, the credit) for the kills that follow.
        /// </summary>
        public static Verdict NoteKill(Player killer, Player victim, out string detail)
        {
            detail = null;

            if (!PropertyManager.GetBool("pk_farm_guard").Item)
                return Verdict.Credit;

            var now = DateTime.UtcNow;

            var deathsLimit = (int)PropertyManager.GetLong("pk_farm_deaths_limit").Item;
            var deathsHours = Math.Max(0.1, PropertyManager.GetDouble("pk_farm_deaths_hours").Item);
            var burstLimit = (int)PropertyManager.GetLong("pk_farm_burst_limit").Item;
            var burstMinutes = Math.Max(1, PropertyManager.GetDouble("pk_farm_burst_minutes").Item);
            var pairLimit = (int)PropertyManager.GetLong("pk_farm_pair_limit").Item;
            var pairHours = Math.Max(0.1, PropertyManager.GetDouble("pk_farm_pair_hours").Item);

            var victimId = victim.Guid.Full;
            var victimKeys = Keys(victimId, victim.Account?.AccountId, Address(victim), true);
            var victimPairKeys = Keys(victimId, victim.Account?.AccountId, Address(victim), false);
            var killerPairKeys = Keys(killer.Guid.Full, killer.Account?.AccountId, Address(killer), false);

            var verdict = Verdict.Credit;

            lock (sync)
            {
                SeedFromKillLog(now, deathsHours);

                var windowStart = now.AddHours(-deathsHours);
                var burstStart = now.AddMinutes(-burstMinutes);

                if (IsBlocked(victimId))
                {
                    verdict = Verdict.VictimBlocked;
                    detail = "blocked by staff";
                }
                else if (!IsExempt(victimId))
                {
                    foreach (var key in victimKeys)
                    {
                        var inWindow = CountSince(deaths, key, windowStart);
                        var inBurst = CountSince(deaths, key, burstStart);

                        if (deathsLimit > 0 && inWindow >= deathsLimit)
                        {
                            verdict = Verdict.VictimFarmedOut;
                            detail = $"{inWindow} deaths in {deathsHours:0.#}h ({key})";
                            break;
                        }

                        if (burstLimit > 0 && inBurst >= burstLimit)
                        {
                            verdict = Verdict.VictimFarmedOut;
                            detail = $"{inBurst} deaths in {burstMinutes:0.#}min ({key})";
                            break;
                        }
                    }
                }

                if (verdict == Verdict.Credit && pairLimit > 0)
                {
                    var pairStart = now.AddHours(-pairHours);

                    foreach (var k in killerPairKeys)
                    {
                        foreach (var v in victimPairKeys)
                        {
                            var had = CountSince(pairCredits, k + "|" + v, pairStart);
                            if (had >= pairLimit)
                            {
                                verdict = Verdict.PairLimit;
                                detail = $"{had} credits in {pairHours:0.#}h ({k} from {v})";
                                break;
                            }
                        }

                        if (verdict != Verdict.Credit)
                            break;
                    }
                }

                // the death counts toward the victim's total whoever got credit for it
                var keep = now.AddHours(-Math.Max(deathsHours, burstMinutes / 60.0));
                foreach (var key in victimKeys)
                    Add(deaths, key, now, keep);

                if (verdict == Verdict.Credit)
                {
                    var keepPairs = now.AddHours(-pairHours);
                    foreach (var k in killerPairKeys)
                    {
                        foreach (var v in victimPairKeys)
                            Add(pairCredits, k + "|" + v, now, keepPairs);
                    }
                }
            }

            if (verdict != Verdict.Credit)
                log.Info($"[PKFARM] no PK quest credit: killer=\"{killer.Name}\" victim=\"{victim.Name}\" reason={verdict} {detail}");

            return verdict;
        }

        /// <summary>How often a character has died to quest-eligible PK kills in the window, and in the burst window</summary>
        public static (int inWindow, int inBurst) DeathCounts(uint characterId, uint? accountId)
        {
            var now = DateTime.UtcNow;
            var hours = Math.Max(0.1, PropertyManager.GetDouble("pk_farm_deaths_hours").Item);
            var minutes = Math.Max(1, PropertyManager.GetDouble("pk_farm_burst_minutes").Item);

            lock (sync)
            {
                SeedFromKillLog(now, hours);

                var inWindow = 0;
                var inBurst = 0;

                foreach (var key in Keys(characterId, accountId, null, true))
                {
                    inWindow = Math.Max(inWindow, CountSince(deaths, key, now.AddHours(-hours)));
                    inBurst = Math.Max(inBurst, CountSince(deaths, key, now.AddMinutes(-minutes)));
                }

                return (inWindow, inBurst);
            }
        }

        /// <summary>The characters that are farmed out right now: (character id, deaths in the window)</summary>
        public static List<(uint characterId, int deaths)> FarmedOut()
        {
            var now = DateTime.UtcNow;
            var hours = Math.Max(0.1, PropertyManager.GetDouble("pk_farm_deaths_hours").Item);
            var minutes = Math.Max(1, PropertyManager.GetDouble("pk_farm_burst_minutes").Item);
            var deathsLimit = (int)PropertyManager.GetLong("pk_farm_deaths_limit").Item;
            var burstLimit = (int)PropertyManager.GetLong("pk_farm_burst_limit").Item;

            var result = new List<(uint, int)>();

            lock (sync)
            {
                SeedFromKillLog(now, hours);

                foreach (var entry in deaths)
                {
                    if (!entry.Key.StartsWith("c:") || !uint.TryParse(entry.Key.Substring(2), out var id))
                        continue;

                    var account = PlayerManager.FindByGuid(id)?.Account?.AccountId;
                    var inWindow = 0;
                    var inBurst = 0;

                    foreach (var key in Keys(id, account, null, true))
                    {
                        inWindow = Math.Max(inWindow, CountSince(deaths, key, now.AddHours(-hours)));
                        inBurst = Math.Max(inBurst, CountSince(deaths, key, now.AddMinutes(-minutes)));
                    }

                    if ((deathsLimit > 0 && inWindow >= deathsLimit) || (burstLimit > 0 && inBurst >= burstLimit))
                        result.Add((id, inWindow));
                }
            }

            return result.OrderByDescending(r => r.Item2).ToList();
        }

        /// <summary>
        /// Arena 1v1: false when this player and this opponent (accounts or addresses) have already been rewarded for
        /// arena_1v1_pair_limit matches against each other in arena_1v1_pair_hours. A match that is allowed is counted
        /// once, however often it is asked about.
        /// </summary>
        public static bool ArenaPairAllowed(uint eventId, uint playerId, uint? playerAccount, string playerAddress, uint opponentId, uint? opponentAccount, string opponentAddress)
        {
            var limit = (int)PropertyManager.GetLong("arena_1v1_pair_limit").Item;
            if (limit <= 0)
                return true;

            var now = DateTime.UtcNow;
            var hours = Math.Max(0.1, PropertyManager.GetDouble("arena_1v1_pair_hours").Item);
            var since = now.AddHours(-hours);

            var mine = Keys(playerId, playerAccount, playerAddress, true);
            var theirs = Keys(opponentId, opponentAccount, opponentAddress, true);

            lock (sync)
            {
                foreach (var a in mine)
                {
                    foreach (var b in theirs)
                    {
                        if (arenaPairs.TryGetValue(a + "|" + b, out var list) && list.Count(e => e.when >= since && e.eventId != eventId) >= limit)
                            return false;
                    }
                }

                foreach (var a in mine)
                {
                    foreach (var b in theirs)
                    {
                        var key = a + "|" + b;
                        if (!arenaPairs.TryGetValue(key, out var list))
                            arenaPairs[key] = list = new List<(DateTime, uint)>();

                        list.RemoveAll(e => e.when < since);
                        if (!list.Any(e => e.eventId == eventId))
                            list.Add((now, eventId));
                    }
                }
            }

            return true;
        }
    }
}
