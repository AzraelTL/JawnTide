using ACE.Common;
using ACE.Database.Models.World;
using ACE.Server.Managers;

namespace ACE.Server.Factories.Tables
{
    /// <summary>
    /// JawnTide loot stages: how often the top results of random loot (Epic and Legendary cantrips, equipment sets,
    /// gear ratings) are kept, and how much a loot profile's quality modifier is allowed to help.
    /// </summary>
    public static class LootStageRates
    {
        private static string bonusSource;
        private static System.Collections.Generic.HashSet<uint> bonusProfiles = new System.Collections.Generic.HashSet<uint>();

        /// <summary>JawnTide: true when the profile is listed in loot_bonus_profiles (Hera's Vault by default)</summary>
        public static bool IsBonus(TreasureDeath profile)
        {
            if (profile == null)
                return false;

            var source = PropertyManager.GetString("loot_bonus_profiles").Item ?? "";
            if (source != bonusSource)
            {
                var set = new System.Collections.Generic.HashSet<uint>();
                foreach (var part in source.Split(',', ';', ' '))
                    if (uint.TryParse(part.Trim(), out var id))
                        set.Add(id);
                bonusProfiles = set;
                bonusSource = source;
            }
            return bonusProfiles.Contains(profile.TreasureType);
        }

        /// <summary>JawnTide: how many times a bonus profile rolls stat mutations (best kept); 1 for every other profile</summary>
        public static int BonusStatRolls(TreasureDeath profile)
        {
            if (!IsBonus(profile))
                return 1;
            return (int)System.Math.Clamp(PropertyManager.GetLong("loot_bonus_stat_rolls").Item, 1, 10);
        }

        /// <summary>JawnTide: armor odds for one loot profile. A value below 0 means "not set": the normal rule applies.</summary>
        public class ArmorOdds
        {
            public double Rating = -1.0;    // chance an armor piece has a gear rating
            public double Twos = -1.0;      // share of rated armor whose rating is 2 (below loot tier 9)
            public double Set = -1.0;       // chance an armor piece has an equipment set
            public bool Own;                // true when the profile is listed by its own id
        }

        private static readonly ArmorOdds noOdds = new ArmorOdds();
        private static string oddsSource;
        private static System.Collections.Generic.Dictionary<uint, ArmorOdds> oddsById = new System.Collections.Generic.Dictionary<uint, ArmorOdds>();
        private static ArmorOdds oddsOther;

        /// <summary>Used by the staff loot commands to try odds out on their own thread without touching the setting</summary>
        [System.ThreadStatic]
        public static ArmorOdds TrialOdds;

        private static double OddsPart(string text)
        {
            if (double.TryParse(text.Trim(), System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out var value) && value >= 0.0)
                return System.Math.Min(value, 1.0);
            return -1.0;
        }

        /// <summary>
        /// JawnTide: loot_armor_odds, a list such as 10006=0.25/0.25/0.34,10007=0.1/0.2/0.34,other=-/0.15/-
        /// Each entry is a loot profile id (or "other" for every profile without an entry of its own) and three
        /// chances: armor has a rating / a rating is a 2 / armor has a set. A dash leaves that one at the normal rule.
        /// </summary>
        public static ArmorOdds GetArmorOdds(TreasureDeath profile)
        {
            if (TrialOdds != null)
                return TrialOdds;

            var source = PropertyManager.GetString("loot_armor_odds").Item ?? "";
            if (source != oddsSource)
            {
                var byId = new System.Collections.Generic.Dictionary<uint, ArmorOdds>();
                ArmorOdds other = null;

                foreach (var entry in source.Split(',', ';', ' '))
                {
                    var halves = entry.Split('=');
                    if (halves.Length != 2)
                        continue;

                    var parts = halves[1].Split('/');
                    if (parts.Length != 3)
                        continue;

                    var odds = new ArmorOdds { Rating = OddsPart(parts[0]), Twos = OddsPart(parts[1]), Set = OddsPart(parts[2]) };

                    var name = halves[0].Trim();
                    if (name.Equals("other", System.StringComparison.OrdinalIgnoreCase))
                        other = odds;
                    else if (uint.TryParse(name, out var id))
                    {
                        odds.Own = true;
                        byId[id] = odds;
                    }
                }

                oddsById = byId;
                oddsOther = other;
                oddsSource = source;
            }

            if (profile != null && oddsById.TryGetValue(profile.TreasureType, out var own))
                return own;

            return oddsOther ?? noOdds;
        }

        /// <summary>
        /// JawnTide: true while the armor piece being made is a jackpot piece: it gets an equipment set, a gear rating
        /// of 2, at least one usable Epic cantrip and the top of the tier's armor level range, all together
        /// </summary>
        [System.ThreadStatic]
        public static bool Jackpot;

        /// <summary>Used by the staff loot commands to try a jackpot chance out on their own thread</summary>
        [System.ThreadStatic]
        public static double? TrialJackpot;

        private static string jackpotSource;
        private static System.Collections.Generic.Dictionary<uint, double> jackpotById = new System.Collections.Generic.Dictionary<uint, double>();
        private static double jackpotOther;

        /// <summary>
        /// JawnTide: loot_armor_jackpot, a list such as 10006=0.02,10007=0.003,other=0.0005
        /// Each entry is a loot profile id (or "other" for every profile without an entry of its own) and the chance,
        /// from 0 to 1, that one of its armor pieces is a jackpot piece
        /// </summary>
        public static double JackpotChance(TreasureDeath profile)
        {
            if (TrialJackpot != null)
                return TrialJackpot.Value;

            var source = PropertyManager.GetString("loot_armor_jackpot").Item ?? "";
            if (source != jackpotSource)
            {
                var byId = new System.Collections.Generic.Dictionary<uint, double>();
                var other = 0.0;

                foreach (var entry in source.Split(',', ';', ' '))
                {
                    var halves = entry.Split('=');
                    if (halves.Length != 2)
                        continue;

                    var chance = OddsPart(halves[1]);
                    if (chance < 0.0)
                        continue;

                    var name = halves[0].Trim();
                    if (name.Equals("other", System.StringComparison.OrdinalIgnoreCase))
                        other = chance;
                    else if (uint.TryParse(name, out var id))
                        byId[id] = chance;
                }

                jackpotById = byId;
                jackpotOther = other;
                jackpotSource = source;
            }

            if (profile != null && jackpotById.TryGetValue(profile.TreasureType, out var own))
                return own;

            return jackpotOther;
        }

        private static readonly string[] junkCantrips = { "Tinkering", "Alchemical", "Cooking", "Fletching", "Salvaging", "Monster Attunement", "Lockpick", "Fealty", "Leadership", "Jumping" };

        /// <summary>An Epic or Legendary cantrip worth having on armor: not an Epic bane and not a crafting or other filler skill</summary>
        public static bool IsUsableCantrip(string name)
        {
            if (string.IsNullOrEmpty(name))
                return false;

            var epic = name.StartsWith("Epic ");
            if (!epic && !name.StartsWith("Legendary "))
                return false;

            if (epic && name.Contains("Bane"))
                return false;

            foreach (var word in junkCantrips)
                if (name.Contains(word))
                    return false;

            return true;
        }

        private static string bonusSetSource;
        private static System.Collections.Generic.List<ACE.Entity.Enum.EquipmentSet> bonusSets = new System.Collections.Generic.List<ACE.Entity.Enum.EquipmentSet>();

        /// <summary>
        /// JawnTide: the armor sets a bonus chest, or a chest with odds of its own in loot_armor_odds, picks from
        /// (loot_bonus_armor_sets, by name). Null when the setting is empty or the profile is neither: any of the usual sets
        /// </summary>
        public static System.Collections.Generic.List<ACE.Entity.Enum.EquipmentSet> BonusSets(TreasureDeath profile, System.Collections.Generic.List<ACE.Entity.Enum.EquipmentSet> allowed)
        {
            if (!IsBonus(profile) && !GetArmorOdds(profile).Own)
                return null;

            var source = PropertyManager.GetString("loot_bonus_armor_sets").Item ?? "";
            if (source != bonusSetSource)
            {
                var list = new System.Collections.Generic.List<ACE.Entity.Enum.EquipmentSet>();
                foreach (var part in source.Split(',', ';', ' '))
                {
                    var word = part.Trim();
                    if (word.Length == 0)
                        continue;
                    if (System.Enum.TryParse<ACE.Entity.Enum.EquipmentSet>(word, true, out var set) && allowed.Contains(set) && !list.Contains(set))
                        list.Add(set);
                }
                bonusSets = list;
                bonusSetSource = source;
            }
            return bonusSets.Count > 0 ? bonusSets : null;
        }

        /// <summary>
        /// loot_quality_edge. Below 0 (the default) loot quality works as in stock ACE: a high enough quality
        /// modifier makes Epics, sets and ratings certain. At 0 or more that is switched off: every profile rolls
        /// them at the plain table chance, and quality instead raises the kept share by (edge x quality).
        /// </summary>
        private static double Edge => PropertyManager.GetDouble("loot_quality_edge").Item;

        /// <summary>
        /// The quality modifier to use for a top-result roll (cantrip level, set, rating, and the number of
        /// cantrips from tier 7): the profile's own, or 0 while loot_quality_edge is on
        /// </summary>
        public static float TopQuality(TreasureDeath profile)
        {
            return Edge >= 0.0 ? 0.0f : profile.LootQualityMod;
        }

        /// <summary>
        /// Set while a monster's loot is being made: loot_island_dungeon_rate_mult for a monster that died in one of
        /// the Peddler's Outpost dungeons, loot_mob_rate_mult for one that died anywhere but the island and its
        /// dungeons, otherwise unset (the island's surface). Chests, vendors and rewards never set it.
        /// </summary>
        [System.ThreadStatic]
        private static double? mobRate;

        /// <summary>
        /// What the kept shares (Epic and Legendary cantrips, equipment sets, gear ratings), the jackpot armor chance
        /// and the Epic Blood Thirst chance are multiplied by for the loot being made right now. 1 = no change
        /// </summary>
        public static double MobRate => mobRate ?? 1.0;

        /// <summary>
        /// Call before making the loot of a monster that died at this landblock, and EndMobLoot after (in a finally)
        /// </summary>
        public static void BeginMobLoot(ushort landblock)
        {
            // the Peddler's Outpost dungeons have a rate of their own (loot_island_dungeon_rate_mult)
            if (ACE.Server.Entity.Landblock.IsIslandDungeonId(landblock))
            {
                var dungeonMult = PropertyManager.GetDouble("loot_island_dungeon_rate_mult").Item;
                mobRate = dungeonMult >= 0.0 && dungeonMult != 1.0 ? dungeonMult : (double?)null;
                return;
            }

            if (ACE.Server.Entity.Landblock.IsIslandLandblockId(landblock))
            {
                mobRate = null;
                return;
            }

            var mult = PropertyManager.GetDouble("loot_mob_rate_mult").Item;
            mobRate = mult >= 0.0 && mult != 1.0 ? mult : (double?)null;
        }

        public static void EndMobLoot()
        {
            mobRate = null;
        }

        /// <summary>
        /// The final say on a top result that has already been rolled. The named setting is the share that is
        /// kept: 1 keeps them all, 0.2 keeps one in five, 0 keeps none. It applies to every loot profile. While
        /// loot_quality_edge is on, the share is multiplied by (1 + edge x the profile's quality), so better
        /// profiles keep a little more.
        /// </summary>
        public static bool Passes(string setting, TreasureDeath profile)
        {
            var rate = PropertyManager.GetDouble(setting).Item;

            if (rate <= 0.0)
                return false;

            var edge = Edge;
            if (edge > 0.0 && rate < 1.0)
                rate *= 1.0 + edge * profile.LootQualityMod;

            if (rate < 1.0 && IsBonus(profile))
                rate *= PropertyManager.GetDouble("loot_bonus_rate_mult").Item;

            // monster loot away from the island (loot_mob_rate_mult) or in its dungeons (loot_island_dungeon_rate_mult)
            rate *= MobRate;

            if (rate >= 1.0)
                return true;

            return ThreadSafeRandom.Next(0.0f, 1.0f) < rate;
        }
    }
}
