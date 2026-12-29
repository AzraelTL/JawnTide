using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

using ACE.Database;
using ACE.Database.Models.World;
using ACE.Entity.Enum;
using ACE.Entity.Enum.Properties;
using ACE.Entity.Models;
using ACE.Server.Entity;
using ACE.Server.Factories;
using ACE.Server.Factories.Tables;
using ACE.Server.Managers;
using ACE.Server.Network;

namespace ACE.Server.Command.Handlers
{
    /// <summary>
    /// JawnTide: /lootcheck rolls random loot with the real loot code and the live settings, and reports how often
    /// the top results came up (Epics, Legendaries, sets, ratings). It works in game, where testlootgen is console
    /// only. Nothing it rolls is kept. A tier is rolled as given, whatever loot_max_tier is, so a new stage can be
    /// checked before it is switched on. A loot profile id is rolled the way its chest or monster rolls it today,
    /// loot_max_tier included.
    /// /loottarget works the jackpot armor chance out for one loot profile from a target and writes it to loot_armor_jackpot.
    /// </summary>
    public static class LootCheckCommands
    {
        private static readonly string[] junkCantrips = { "Tinkering", "Alchemical", "Cooking", "Fletching", "Salvaging", "Monster Attunement", "Lockpick", "Fealty", "Leadership", "Jumping" };

        private static bool IsJunk(string cantrip)
        {
            foreach (var word in junkCantrips)
                if (cantrip.Contains(word))
                    return true;
            return false;
        }

        private static readonly HashSet<int> softMaterials = new HashSet<int> { 3, 4, 5, 6, 7, 8, 52, 53, 54, 55 };   // cloth and leather

        /// <summary>
        /// The rest of what the TopLoot looting profile asks of an armor piece, beyond the set, the rating and the
        /// Epic: real armor, not cloth or leather, and armor level 468+ (any piece), or 297+ on head, hands or feet,
        /// or 270+ on a body piece (the last two not for armor with a base skill wield requirement)
        /// </summary>
        private static bool ProfileTakes(ACE.Server.WorldObjects.WorldObject wo)
        {
            if (wo.ItemType != ItemType.Armor)
                return false;

            if (softMaterials.Contains((int)(wo.MaterialType ?? 0)))
                return false;

            if ((wo.Name ?? "").Contains("leather", StringComparison.OrdinalIgnoreCase))
                return false;

            var al = wo.ArmorLevel ?? 0;
            if (al >= 468)
                return true;

            if ((int)(wo.GetProperty(PropertyInt.WieldRequirements) ?? 0) == 2)
                return false;

            var coverage = (uint)(wo.GetProperty(PropertyInt.ClothingPriority) ?? 0);
            var slots = (uint)(wo.GetProperty(PropertyInt.ValidLocations) ?? 0);

            return ((coverage & 0x1C000) != 0 && al >= 297) || (slots >= 512 && al >= 270);
        }

        private class Tally
        {
            public int Items, AnyCantrip, AnyMajor, TwoMajors, AnyEpic, TwoEpics, AnyLegendary;
            public int Armor, ArmorSet, ArmorRating, ArmorSetAndRating, ArmorAllThree, OtherRating;
            public int ArmorTwo, ArmorTwoSet, ArmorTwoSetEpic, ArmorPicked;
            public SortedDictionary<string, int> SetCounts = new SortedDictionary<string, int>();
        }

        private static Tally Roll(TreasureDeath profile, int numItems)
        {
            var t = new Tally();

            // the same call a chest or a corpse makes for each of its magic items. (The older single item call
            // takes another road through the loot code: no gear ratings and its own set rule, so it must not be used here.)
            for (var i = 0; i < numItems; i++)
            {
                var wo = LootGenerationFactory.CreateRandomLootObjects_New(profile, ACE.Server.Factories.Enum.TreasureItemCategory.MagicItem);
                if (wo == null)
                    continue;

                t.Items++;

                int majors = 0, epics = 0, legendaries = 0, cantrips = 0, usable = 0;
                foreach (var spellId in wo.Biota.GetKnownSpellsIds(wo.BiotaDatabaseLock))
                {
                    var name = new ACE.Server.Entity.Spell(spellId, false).Name ?? "";
                    if (name.StartsWith("Minor ")) cantrips++;
                    else if (name.StartsWith("Major ")) { cantrips++; majors++; }
                    else if (name.StartsWith("Epic ")) { cantrips++; epics++; if (!name.Contains("Bane") && !IsJunk(name)) usable++; }
                    else if (name.StartsWith("Legendary ")) { cantrips++; legendaries++; if (!IsJunk(name)) usable++; }
                }

                if (cantrips > 0) t.AnyCantrip++;
                if (majors > 0) t.AnyMajor++;
                if (majors > 1) t.TwoMajors++;
                if (epics > 0) t.AnyEpic++;
                if (epics > 1) t.TwoEpics++;
                if (legendaries > 0) t.AnyLegendary++;

                var rated = (wo.GearDamage ?? 0) > 0 || (wo.GearDamageResist ?? 0) > 0 || (wo.GearCritDamage ?? 0) > 0 || (wo.GearCritDamageResist ?? 0) > 0
                    || (wo.GearCrit ?? 0) > 0 || (wo.GearCritResist ?? 0) > 0 || (wo.GearHealingBoost ?? 0) > 0 || (wo.GearMaxHealth ?? 0) > 0;

                if ((wo.ArmorLevel ?? 0) > 0 && !wo.IsShield && wo.ItemType != ItemType.Jewelry)
                {
                    t.Armor++;
                    var set = wo.EquipmentSetId != null;
                    if (set) t.ArmorSet++;
                    if (rated) t.ArmorRating++;
                    if (set && rated) t.ArmorSetAndRating++;
                    if (set && rated && epics + legendaries > 0) t.ArmorAllThree++;

                    var two = (wo.GearCritDamage ?? 0) >= 2 || (wo.GearCritDamageResist ?? 0) >= 2;
                    if (two) t.ArmorTwo++;
                    if (two && set)
                    {
                        t.ArmorTwoSet++;
                        var setName = wo.EquipmentSetId.ToString();
                        t.SetCounts[setName] = t.SetCounts.TryGetValue(setName, out var seen) ? seen + 1 : 1;
                    }
                    if (two && set && usable > 0) t.ArmorTwoSetEpic++;
                    if (two && set && usable > 0 && ProfileTakes(wo)) t.ArmorPicked++;
                }
                else if (rated)
                    t.OtherRating++;

                wo.Destroy();
            }

            return t;
        }

        /// <summary>Magic items in one roll of the profile (one chest pull, one corpse), on average</summary>
        private static double PullSize(TreasureDeath profile)
        {
            return Math.Max(0.0, (profile.MagicItemMinAmount + profile.MagicItemMaxAmount) / 2.0 * Math.Clamp(profile.MagicItemChance, 0, 100) / 100.0);
        }

        [CommandHandler("lootcheck", AccessLevel.Admin, CommandHandlerFlag.None, 1,
            "Rolls random loot and reports how often Epics, sets and ratings come up. Nothing is kept.",
            "<tier 1-9, or a loot profile id, or: wcid <monster or chest wcid>> [quality 0-1, default 0] [items, default 5000, at most 20000] [mob = as a monster away from the island] [podungeon = as a monster in a Peddler's Outpost dungeon]")]
        public static void HandleLootCheck(Session session, params string[] parameters)
        {
            var fromWcid = "";

            // the word mob anywhere: roll it as the loot of a monster away from the island (loot_mob_rate_mult applies)
            // the word podungeon: as a monster in a Peddler's Outpost dungeon (loot_island_dungeon_rate_mult applies)
            var asDungeon = parameters.Any(p => p.Equals("podungeon", StringComparison.OrdinalIgnoreCase));
            var asMob = !asDungeon && parameters.Any(p => p.Equals("mob", StringComparison.OrdinalIgnoreCase));
            if (asMob || asDungeon)
            {
                parameters = parameters.Where(p => !p.Equals("mob", StringComparison.OrdinalIgnoreCase) && !p.Equals("podungeon", StringComparison.OrdinalIgnoreCase)).ToArray();
                if (parameters.Length == 0)
                {
                    CommandHandlerHelper.WriteOutputInfo(session, "Usage: /lootcheck <tier 1-9, or a loot profile id, or: wcid <wcid>> [quality 0-1] [items] [mob or podungeon]");
                    return;
                }
            }

            if (parameters[0].Equals("wcid", StringComparison.OrdinalIgnoreCase))
            {
                if (parameters.Length < 2 || !uint.TryParse(parameters[1], out var wcid))
                {
                    CommandHandlerHelper.WriteOutputInfo(session, "Usage: /lootcheck wcid <monster or chest wcid> [quality, ignored] [items]");
                    return;
                }

                var weenie = DatabaseManager.World.GetCachedWeenie(wcid);
                var treasure = weenie?.GetProperty(PropertyDataId.DeathTreasureType);

                if (treasure == null || treasure.Value == 0)
                {
                    CommandHandlerHelper.WriteOutputInfo(session, weenie == null ? $"There is no weenie {wcid}." : $"Weenie {wcid} has no death treasure profile (a chest's loot comes from its generator list: use that profile id).");
                    return;
                }

                fromWcid = $"wcid {wcid}: ";
                parameters = new[] { treasure.Value.ToString() }.Concat(parameters.Skip(2)).ToArray();
            }

            if (!int.TryParse(parameters[0], out var tierOrProfile) || tierOrProfile < 1)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Usage: /lootcheck <tier 1-9, or a loot profile id, or: wcid <wcid>> [quality 0-1] [items]");
                return;
            }

            var quality = 0.0f;
            if (parameters.Length > 1 && (!float.TryParse(parameters[1], NumberStyles.Float, CultureInfo.InvariantCulture, out quality) || quality < 0.0f || quality > 1.0f))
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Quality must be a number from 0 to 1.");
                return;
            }

            var numItems = 5000;
            if (parameters.Length > 2 && !int.TryParse(parameters[2], out numItems))
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Items must be a whole number.");
                return;
            }
            numItems = Math.Clamp(numItems, 100, 20000);

            TreasureDeath profile = null;
            var what = "";
            var pullSize = 0.0;

            if (tierOrProfile > 9)
            {
                profile = DatabaseManager.World.GetCachedDeathTreasure((uint)tierOrProfile);
                if (profile == null)
                {
                    CommandHandlerHelper.WriteOutputInfo(session, $"There is no loot profile {tierOrProfile}.");
                    return;
                }
                var ownTier = profile.Tier;
                pullSize = PullSize(profile);
                profile = LootGenerationFactory.ApplyLootTierCap(profile);
                what = $"{fromWcid}loot profile {tierOrProfile} (Tier {ownTier}, quality {profile.LootQualityMod:0.###}, {pullSize:0.##} magic items a roll), rolled as it rolls now (Tier {profile.Tier})";
            }
            else
            {
                // a bare tier: the usual monster item mix (8)
                profile = new TreasureDeath { Tier = tierOrProfile, LootQualityMod = quality, MagicItemTreasureTypeSelectionChances = 8 };
                what = $"Tier {tierOrProfile}, quality {quality:0.###}, the usual monster item mix";
            }

            Tally t;
            if (asMob || asDungeon)
            {
                ACE.Server.Factories.Tables.LootStageRates.BeginMobLoot(asDungeon ? ACE.Server.Entity.Landblock.AnIslandDungeonId : (ushort)0);
                try
                {
                    t = Roll(profile, numItems);
                }
                finally
                {
                    ACE.Server.Factories.Tables.LootStageRates.EndMobLoot();
                }

                what += asDungeon
                    ? $", as a monster in a Peddler's Outpost dungeon (loot_island_dungeon_rate_mult {PropertyManager.GetDouble("loot_island_dungeon_rate_mult").Item:0.###})"
                    : $", as a monster away from the island (loot_mob_rate_mult {PropertyManager.GetDouble("loot_mob_rate_mult").Item:0.###})";
            }
            else
                t = Roll(profile, numItems);

            string PerPull(int count) => pullSize <= 0 || count == 0 ? "" : $"   about 1 per {t.Items / pullSize / count:N0} rolls of this profile (chest pulls or corpses)";

            string Pct(int count, int of) => of == 0 ? "none rolled" : count == 0 ? "0" : $"{count * 100.0 / of:0.##}% ({count:N0}, 1 in {(double)of / count:N0})";

            var lines = new List<string>
            {
                $"Loot check: {t.Items:N0} magic items, {what}.",
                $"Any cantrip: {Pct(t.AnyCantrip, t.Items)}",
                $"A Major: {Pct(t.AnyMajor, t.Items)}   Two or more Majors: {Pct(t.TwoMajors, t.Items)}",
                $"An Epic: {Pct(t.AnyEpic, t.Items)}   Two or more Epics: {Pct(t.TwoEpics, t.Items)}",
                $"A Legendary: {Pct(t.AnyLegendary, t.Items)}",
                $"Armor pieces: {t.Armor:N0}. With a set: {Pct(t.ArmorSet, t.Armor)}   With a rating: {Pct(t.ArmorRating, t.Armor)}",
                $"Armor with a set and a rating: {Pct(t.ArmorSetAndRating, t.Armor)}   With an Epic too: {Pct(t.ArmorAllThree, t.Armor)}",
                $"Ratings on anything else (clothing, cloaks, jewelry): {t.OtherRating:N0}",
                $"Armor with crit damage or crit damage resist 2+: {Pct(t.ArmorTwo, t.Armor)}",
                $"  and a set: {Pct(t.ArmorTwoSet, t.Armor)}{PerPull(t.ArmorTwoSet)}",
                $"  and a set and a usable Epic: {Pct(t.ArmorTwoSetEpic, t.Armor)}{PerPull(t.ArmorTwoSetEpic)}",
                $"  and the TopLoot profile would pick it up (armor level floors, no cloth or leather): {Pct(t.ArmorPicked, t.Armor)}{PerPull(t.ArmorPicked)}",
            };

            if (t.SetCounts.Count > 0)
                lines.Add("  sets on those: " + string.Join(", ", t.SetCounts.Select(kv => $"{kv.Key} {kv.Value}")));

            foreach (var line in lines)
                CommandHandlerHelper.WriteOutputInfo(session, line);
        }

        [CommandHandler("loottarget", AccessLevel.Admin, CommandHandlerFlag.None, 2,
            "Works out the jackpot chance a loot profile needs so that one armor piece the TopLoot looting profile picks up (Set + rating 2 + usable Epic, armor level floors, no cloth or leather) turns up about once per the given number of rolls, and writes it to loot_armor_jackpot.",
            "<loot profile id, or other> <rolls per piece, e.g. 30> (a roll is one chest pull or one corpse; other = monsters and every chest without its own entry). /loottarget <loot profile id, or other> off removes the entry")]
        public static void HandleLootTarget(Session session, params string[] parameters)
        {
            var isOther = parameters[0].Equals("other", StringComparison.OrdinalIgnoreCase);
            uint profileNumber = 0;

            if (!isOther && (!uint.TryParse(parameters[0], out profileNumber) || profileNumber < 10))
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Usage: /loottarget <loot profile id, or other> <rolls per piece>   or   /loottarget <loot profile id, or other> off");
                return;
            }

            // "other" is every loot profile without an entry of its own: monsters and the remaining chests
            var profileId = isOther ? "other" : profileNumber.ToString();
            var label = isOther ? "Every other loot profile (monsters and other chests)" : $"Loot profile {profileId}";

            var current = PropertyManager.GetString("loot_armor_jackpot").Item ?? "";
            var kept = current.Split(new[] { ',', ';', ' ' }, StringSplitOptions.RemoveEmptyEntries).Where(e => !e.StartsWith(profileId + "=", StringComparison.OrdinalIgnoreCase)).ToList();

            if (parameters[1].Equals("off", StringComparison.OrdinalIgnoreCase))
            {
                var without = string.Join(",", kept);
                PropertyManager.ModifyString("loot_armor_jackpot", without);
                PlayerManager.BroadcastSettingChangeToAuditChannel(session?.Player, "loot_armor_jackpot", $"Successfully changed server string property loot_armor_jackpot to {without}");
                CommandHandlerHelper.WriteOutputInfo(session, $"{label} has no jackpot armor now. loot_armor_jackpot is now: {(without.Length == 0 ? "(empty)" : without)}");
                return;
            }

            if (!double.TryParse(parameters[1], NumberStyles.Float, CultureInfo.InvariantCulture, out var target) || target < 1.0)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Rolls per piece must be a number, 1 or more.");
                return;
            }

            TreasureDeath stored;

            if (isOther)
            {
                // measured on a typical top tier corpse: 3 magic items, the usual monster item mix, low quality
                var maxTier = (int)PropertyManager.GetLong("loot_max_tier").Item;
                stored = new TreasureDeath
                {
                    Tier = maxTier > 0 ? Math.Min(maxTier, 8) : 8,
                    LootQualityMod = 0.1f,
                    MagicItemChance = 100,
                    MagicItemMinAmount = 3,
                    MagicItemMaxAmount = 3,
                    MagicItemTreasureTypeSelectionChances = 8,
                };
                label += $", measured on a typical Tier {stored.Tier} corpse (3 magic items, quality 0.1)";
            }
            else
            {
                stored = DatabaseManager.World.GetCachedDeathTreasure(profileNumber);
                if (stored == null)
                {
                    CommandHandlerHelper.WriteOutputInfo(session, $"There is no loot profile {profileId}.");
                    return;
                }
            }

            var pullSize = PullSize(stored);
            var profile = LootGenerationFactory.ApplyLootTierCap(stored);

            if (pullSize <= 0)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"{label} rolls no magic items.");
                return;
            }

            // measure it twice with the real loot code and the live settings: with no jackpot pieces at all,
            // and with every armor piece that can be one made one
            Tally none, all;
            try
            {
                LootStageRates.TrialJackpot = 0.0;
                none = Roll(profile, 20000);
                LootStageRates.TrialJackpot = 1.0;
                all = Roll(profile, 20000);
            }
            finally
            {
                LootStageRates.TrialJackpot = null;
            }

            if (none.Items == 0 || all.Items == 0 || all.ArmorPicked == 0)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"{label} (rolling at Tier {profile.Tier}) cannot give a jackpot piece right now: with every armor piece a jackpot, {all.Armor:N0} armor pieces gave {all.ArmorTwoSet:N0} with a set and a rating of 2, {all.ArmorTwoSetEpic:N0} of those with a usable Epic, and {all.ArmorPicked:N0} the looting profile would keep. Jackpots need loot tier 7 or 8, loot_ratings_min_tier at or below the tier, and ratings, sets and Epics not switched off.");
                return;
            }

            var basePerPull = (double)none.ArmorPicked / none.Items * pullSize;     // kept pieces per roll with no jackpots
            var fullPerPull = (double)all.ArmorPicked / all.Items * pullSize;       // kept pieces per roll when every eligible piece is one
            var wanted = 1.0 / target;

            double chance;
            if (wanted <= basePerPull)
                chance = 0.0;
            else if (fullPerPull <= basePerPull)
                chance = 1.0;
            else
                chance = Math.Min(1.0, (wanted - basePerPull) / (fullPerPull - basePerPull));

            string F(double v) => Math.Round(v, 5).ToString("0.#####", CultureInfo.InvariantCulture);

            kept.Add($"{profileId}={F(chance)}");
            var value = string.Join(",", kept);

            PropertyManager.ModifyString("loot_armor_jackpot", value);
            PlayerManager.BroadcastSettingChangeToAuditChannel(session?.Player, "loot_armor_jackpot", $"Successfully changed server string property loot_armor_jackpot to {value}");

            var expected = basePerPull + chance * (fullPerPull - basePerPull);

            var lines = new List<string>
            {
                $"{label} (Tier {stored.Tier}, rolling at Tier {profile.Tier}, {pullSize:0.##} magic items a roll, {all.Armor * 100.0 / all.Items:0.#}% of them armor).",
                $"Without jackpots the TopLoot profile keeps about one armor piece per {(basePerPull > 0 ? (1.0 / basePerPull).ToString("N0") : "(none in 20,000 items)")} rolls.",
                $"With every armor piece that can be one a jackpot: one per {1.0 / fullPerPull:N1} rolls ({all.ArmorPicked * 100.0 / Math.Max(1, all.Armor):0.#}% of armor pieces are kept; the rest are cloth, leather or shields, or miss a floor).",
                $"Jackpot chance set: {F(chance * 100)}% of armor pieces. Expect a kept piece about once per {(expected > 0 ? (1.0 / expected).ToString("N0") : "?")} rolls.",
            };

            if (chance >= 1.0)
                lines.Add($"That is the most this profile can give. The target of {target:N0} is out of reach.");
            if (chance <= 0.0)
                lines.Add($"It already meets the target of {target:N0} without jackpots (loot_armor_odds may be set high for it), so the jackpot chance is 0.");

            lines.Add($"loot_armor_jackpot is now: {value}");
            lines.Add(isOther ? "Check a monster with: /lootcheck wcid <its wcid> 0 20000" : $"Check it with: /lootcheck {profileId} 0 20000");

            foreach (var line in lines)
                CommandHandlerHelper.WriteOutputInfo(session, line);
        }
    }
}
