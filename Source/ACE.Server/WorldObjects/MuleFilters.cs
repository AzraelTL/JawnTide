using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text.RegularExpressions;

using ACE.Entity.Enum;
using ACE.Entity.Enum.Properties;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide: the filter words shared by /mule purge and /mule search (see Player_MulePurge.cs for the list).
    /// Kept apart from Player so the words can be checked without a running world.
    /// </summary>
    public static class MuleFilters
    {
        private static readonly Regex PurgeToken = new Regex(@"(-?[a-z]+):(""[^""]*""|\S+)|([a-z]+)\s*(<=|>=|<|>|=)\s*(-?[\d.]+)|(""[^""]*""|\S+)",
            RegexOptions.IgnoreCase | RegexOptions.Compiled);

        /// <summary>Words after "key:" that /mule search understands; any other "x:y" in a search is part of its text pattern.</summary>
        private static readonly HashSet<string> MuleFilterKeys = new HashSet<string> { "type", "spell", "material", "mat", "suit", "set", "name", "skill", "weapon", "slot", "element", "imbue", "wield" };

        private static readonly HashSet<string> MuleFilterFields = new HashSet<string> { "al", "level", "wield", "value", "work", "lore", "dmg", "spells", "tinks", "dr", "drr", "cd", "cdr", "crit", "critr", "heal", "vit" };

        public const string Help =
            "type:armor|shield|clothing|jewelry|melee|missile|caster|weapon|salvage|gem|food|key|manastone|component|misc, " +
            "skill:2h|heavy|light|finesse|missile|war|void|life, weapon:sword|axe|mace|spear|dagger|staff|unarmed|bow|crossbow|thrown|2h, " +
            "slot:head|chest|abdomen|upperarms|lowerarms|hands|upperlegs|lowerlegs|feet|necklace|bracelet|ring|trinket|cloak|shirt|pants|shield, " +
            "element:slash|pierce|bludgeon|cold|fire|acid|electric|nether, imbue:cs|cb|ar|slash|pierce|bludgeon|acid|cold|electric|fire|nether|melee|missile|magic, " +
            "material:cloth|leather|metal|gem|stone|wood|ceramic or a material name, set:TEXT, spell:TEXT, name:TEXT (a - in front means not, e.g. -spell:legendary), " +
            "and numbers with < <= > >= = : wield, level, al, dmg, work, tinks, value, lore, spells, dr, drr, cd, cdr, crit, critr, heal, vit (e.g. wield=420, al>=400, cd>=2).";

        /// <summary>
        /// JawnTide: turns filter words into tests on an item. Returns null after saying why when a word is wrong.
        /// forSearch (/mule search): only the known "key:value" and "field op number" words are filters; everything else is
        /// handed back in <paramref name="rest"/> as the search's text pattern. Otherwise (/mule purge) a plain word means
        /// "the name contains it" and an unknown key is an error, so a typo never widens a purge.
        /// </summary>
        public static List<Func<WorldObject, bool>> Parse(string args, Action<string> Say, bool forSearch, out string rest, Func<string, HashSet<uint>> loadSuit, Func<WorldObject, IEnumerable<uint>> spellIds)
        {
            rest = "";
            var filters = new List<Func<WorldObject, bool>>();
            var types = new List<Func<WorldObject, bool>>();
            var skills = new List<Func<WorldObject, bool>>();
            var weapons = new List<Func<WorldObject, bool>>();
            var slots = new List<Func<WorldObject, bool>>();
            var restText = new System.Text.StringBuilder(args ?? "");
            var cut = new List<(int Index, int Length)>();

            foreach (Match m in PurgeToken.Matches(args ?? ""))
            {
                string Unquote(string s) => s.Length >= 2 && s[0] == '"' && s[^1] == '"' ? s[1..^1] : s;

                if (m.Groups[1].Success)
                {
                    var key = m.Groups[1].Value.ToLowerInvariant();
                    var val = Unquote(m.Groups[2].Value);
                    var not = key.StartsWith("-");
                    key = key.TrimStart('-');

                    if (forSearch && !MuleFilterKeys.Contains(key))
                        continue;   // part of the text pattern
                    cut.Add((m.Index, m.Length));

                    Func<WorldObject, bool> f;
                    Func<WorldObject, bool> known = wo => true;   // whether the item says what this filter looks at
                    switch (key)
                    {
                        case "type":
                            var t = PurgeType(val);
                            if (t == null) { Say($"Unknown type: {val}. Use armor, shield, clothing, jewelry, melee, missile, caster, weapon, salvage, gem, food, key, manastone, component or misc."); return null; }
                            if (not) filters.Add(wo => !t(wo)); else types.Add(t);
                            continue;
                        case "skill":
                            var sk = MuleSkill(val);
                            if (sk == null) { Say($"Unknown skill: {val}. Use 2h, heavy, light, finesse, missile, war, void or life."); return null; }
                            if (not) filters.Add(wo => MuleItemSkill(wo) != Skill.None && MuleItemSkill(wo) != sk.Value); else skills.Add(wo => MuleItemSkill(wo) == sk.Value);
                            continue;
                        case "weapon":
                            var wt = MuleWeaponType(val);
                            if (wt == null) { Say($"Unknown weapon: {val}. Use sword, axe, mace, spear, dagger, staff, unarmed, bow, crossbow, thrown or 2h."); return null; }
                            if (not) filters.Add(wo => wo.W_WeaponType != WeaponType.Undef && wo.W_WeaponType != wt.Value); else weapons.Add(wo => wo.W_WeaponType == wt.Value);
                            continue;
                        case "slot":
                            var mask = MuleSlot(val);
                            if (mask == EquipMask.None) { Say($"Unknown slot: {val}. Use head, chest, abdomen, upperarms, lowerarms, hands, upperlegs, lowerlegs, feet, necklace, bracelet, ring, trinket, cloak, shirt, pants or shield."); return null; }
                            if (not) filters.Add(wo => (wo.ValidLocations ?? EquipMask.None) != EquipMask.None && ((wo.ValidLocations ?? EquipMask.None) & mask) == 0);
                            else slots.Add(wo => ((wo.ValidLocations ?? EquipMask.None) & mask) != 0);
                            continue;
                        case "element":
                            var dt = MuleElement(val);
                            if (dt == DamageType.Undef) { Say($"Unknown element: {val}. Use slash, pierce, bludgeon, cold, fire, acid, electric or nether."); return null; }
                            known = wo => wo.W_DamageType != DamageType.Undef;
                            f = wo => (wo.W_DamageType & dt) != 0;
                            break;
                        case "imbue":
                            var imb = MuleImbue(val);
                            if (imb == ImbuedEffectType.Undef) { Say($"Unknown imbue: {val}. Use cs, cb, ar, slash, pierce, bludgeon, acid, cold, electric, fire, nether, melee, missile or magic."); return null; }
                            f = wo => (wo.ImbuedEffect & imb) != 0;
                            break;
                        case "wield":
                            if (!double.TryParse(val, NumberStyles.Float, CultureInfo.InvariantCulture, out var wieldNum)) { Say($"Not a number: {m.Value}. Use wield:420, or wield>=400."); return null; }
                            known = wo => MuleWieldSkill(wo).HasValue;
                            f = wo => MuleWieldSkill(wo) is double w && Math.Abs(w - wieldNum) < 0.0001;
                            break;
                        case "spell":
                            Regex rx;
                            try { rx = new Regex(val, RegexOptions.IgnoreCase, TimeSpan.FromMilliseconds(200)); }
                            catch (ArgumentException) { Say($"That spell pattern isn't valid: {val}"); return null; }
                            f = wo => spellIds(wo).Any(id => SafeMatch(rx, new ACE.Server.Entity.Spell(id, false).Name));
                            break;
                        case "material":
                        case "mat":
                            var mat = PurgeMaterial(val);
                            known = wo => wo.MaterialType.HasValue && wo.MaterialType.Value != ACE.Entity.Enum.MaterialType.Unknown;
                            f = wo => known(wo) && mat((uint)wo.MaterialType.Value);
                            break;
                        case "suit":
                            // the items of a suit saved on the website (e.g. the Suit Builder's "beaten items" list)
                            var suitGuids = loadSuit(val);
                            if (suitGuids == null) { Say($"There's no saved suit {val.ToUpperInvariant()} for this mule or your account."); return null; }
                            f = wo => suitGuids.Contains(wo.Guid.Full);
                            break;
                        case "set":
                            f = wo => (wo.EquipmentSetId?.ToString() ?? "").Contains(val.Replace(" ", ""), StringComparison.OrdinalIgnoreCase);
                            break;
                        case "name":
                            f = wo => (wo.NameWithMaterial ?? wo.Name ?? "").Contains(val, StringComparison.OrdinalIgnoreCase);
                            break;
                        default:
                            Say($"Unknown filter: {m.Value}");
                            return null;
                    }
                    // erring on the side of caution: "not X" never matches an item that doesn't say what it is
                    filters.Add(not ? wo => known(wo) && !f(wo) : f);
                }
                else if (m.Groups[3].Success)
                {
                    var field = m.Groups[3].Value.ToLowerInvariant();
                    var op = m.Groups[4].Value;

                    if (forSearch && !MuleFilterFields.Contains(field))
                        continue;   // part of the text pattern
                    cut.Add((m.Index, m.Length));

                    if (!double.TryParse(m.Groups[5].Value, NumberStyles.Float, CultureInfo.InvariantCulture, out var num)) { Say($"Not a number: {m.Value}"); return null; }

                    Func<WorldObject, double?> get = field switch
                    {
                        "al" => wo => wo.GetProperty(PropertyInt.ArmorLevel),
                        "level" => wo => PurgeWieldLevel(wo),
                        "wield" => wo => MuleWieldSkill(wo),
                        "value" => wo => wo.Value,
                        "work" => wo => wo.Workmanship,
                        "lore" => wo => wo.GetProperty(PropertyInt.ItemDifficulty),
                        "dmg" => wo => wo.GetProperty(PropertyInt.Damage),
                        "spells" => wo => spellIds(wo).Count(),
                        "tinks" => wo => wo.NumTimesTinkered,
                        "dr" => wo => wo.GetProperty(PropertyInt.GearDamage),
                        "drr" => wo => wo.GetProperty(PropertyInt.GearDamageResist),
                        "cd" => wo => wo.GetProperty(PropertyInt.GearCritDamage),
                        "cdr" => wo => wo.GetProperty(PropertyInt.GearCritDamageResist),
                        "crit" => wo => wo.GetProperty(PropertyInt.GearCrit),
                        "critr" => wo => wo.GetProperty(PropertyInt.GearCritResist),
                        "heal" => wo => wo.GetProperty(PropertyInt.GearHealingBoost),
                        "vit" => wo => wo.GetProperty(PropertyInt.GearMaxHealth),
                        _ => null
                    };
                    if (get == null) { Say($"Unknown field: {field}. Use wield, level, al, dmg, work, tinks, value, lore, spells, dr, drr, cd, cdr, crit, critr, heal or vit."); return null; }

                    // erring on the side of caution: an item without the property never matches (no armor level, no level requirement, ...)
                    filters.Add(wo =>
                    {
                        var got = get(wo);
                        if (!got.HasValue)
                            return false;
                        var v = got.Value;
                        return op switch { "<" => v < num, "<=" => v <= num, ">" => v > num, ">=" => v >= num, _ => Math.Abs(v - num) < 0.0001 };
                    });
                }
                else if (!forSearch)
                {
                    var word = Unquote(m.Groups[6].Value);
                    filters.Add(wo => (wo.NameWithMaterial ?? wo.Name ?? "").Contains(word, StringComparison.OrdinalIgnoreCase));
                }
            }

            // several words of one kind mean any of them (type:armor type:shield, skill:2h skill:heavy)
            foreach (var group in new[] { types, skills, weapons, slots })
                if (group.Count > 0)
                {
                    var any = group.ToList();
                    filters.Add(wo => any.Any(t => t(wo)));
                }

            if (forSearch)
            {
                foreach (var (index, length) in cut.OrderByDescending(c => c.Index))
                    restText.Remove(index, length);
                rest = Regex.Replace(restText.ToString(), @"\s+", " ").Trim();
            }

            return filters;
        }

        /// <summary>The skill an item is used with: a weapon's own skill, else the skill its wield requirement names (wands).</summary>
        private static Skill MuleItemSkill(WorldObject wo)
        {
            if (wo.WeaponSkill != Skill.None)
                return wo.WeaponSkill;
            foreach (var (req, type, _) in MuleWieldSlots)
            {
                var r = wo.GetProperty(req);
                if (r == (int)WieldRequirement.Skill || r == (int)WieldRequirement.RawSkill)
                    return (Skill)(wo.GetProperty(type) ?? 0);
            }
            return Skill.None;
        }

        private static readonly (PropertyInt Req, PropertyInt Type, PropertyInt Diff)[] MuleWieldSlots =
        {
            (PropertyInt.WieldRequirements, PropertyInt.WieldSkillType, PropertyInt.WieldDifficulty),
            (PropertyInt.WieldRequirements2, PropertyInt.WieldSkillType2, PropertyInt.WieldDifficulty2),
            (PropertyInt.WieldRequirements3, PropertyInt.WieldSkillType3, PropertyInt.WieldDifficulty3),
            (PropertyInt.WieldRequirements4, PropertyInt.WieldSkillType4, PropertyInt.WieldDifficulty4),
        };

        /// <summary>The skill number an item needs to be wielded ("420 wield"); null when it has no skill requirement.</summary>
        private static double? MuleWieldSkill(WorldObject wo)
        {
            foreach (var (req, _, diff) in MuleWieldSlots)
            {
                var r = wo.GetProperty(req);
                if (r == (int)WieldRequirement.Skill || r == (int)WieldRequirement.RawSkill)
                    return wo.GetProperty(diff);
            }
            return null;
        }

        private static string MuleWord(string s) => (s ?? "").ToLowerInvariant().Replace(" ", "").Replace("-", "").Replace("_", "");

        private static Skill? MuleSkill(string name) => MuleWord(name) switch
        {
            "2h" or "twohanded" or "twohand" or "th" or "twohandedcombat" => Skill.TwoHandedCombat,
            "heavy" or "heavyweapons" => Skill.HeavyWeapons,
            "light" or "lightweapons" => Skill.LightWeapons,
            "finesse" or "finesseweapons" => Skill.FinesseWeapons,
            "missile" or "missileweapons" => Skill.MissileWeapons,
            "war" or "warmagic" => Skill.WarMagic,
            "void" or "voidmagic" => Skill.VoidMagic,
            "life" or "lifemagic" => Skill.LifeMagic,
            _ => null
        };

        private static WeaponType? MuleWeaponType(string name) => MuleWord(name) switch
        {
            "sword" or "swords" => WeaponType.Sword,
            "axe" or "axes" => WeaponType.Axe,
            "mace" or "maces" => WeaponType.Mace,
            "spear" or "spears" => WeaponType.Spear,
            "dagger" or "daggers" => WeaponType.Dagger,
            "staff" or "staves" or "staffs" => WeaponType.Staff,
            "unarmed" or "ua" => WeaponType.Unarmed,
            "bow" or "bows" => WeaponType.Bow,
            "crossbow" or "crossbows" or "xbow" => WeaponType.Crossbow,
            "thrown" or "atlatl" or "atlatls" => WeaponType.Thrown,
            "2h" or "twohanded" or "twohand" or "th" => WeaponType.TwoHanded,
            _ => null
        };

        private static EquipMask MuleSlot(string name) => MuleWord(name) switch
        {
            "head" or "helm" or "helmet" => EquipMask.HeadWear,
            "chest" => EquipMask.ChestArmor,
            "abdomen" or "girth" => EquipMask.AbdomenArmor,
            "upperarms" or "upperarm" or "pauldrons" => EquipMask.UpperArmArmor,
            "lowerarms" or "lowerarm" or "bracers" => EquipMask.LowerArmArmor,
            "hands" or "hand" or "gauntlets" or "gloves" => EquipMask.HandWear,
            "upperlegs" or "upperleg" or "tassets" => EquipMask.UpperLegArmor,
            "lowerlegs" or "lowerleg" or "greaves" => EquipMask.LowerLegArmor,
            "feet" or "foot" or "boots" or "shoes" => EquipMask.FootWear,
            "necklace" or "neck" or "amulet" => EquipMask.NeckWear,
            "bracelet" or "wrist" or "bracelets" => EquipMask.WristWear,
            "ring" or "rings" or "finger" => EquipMask.FingerWear,
            "trinket" or "trinkets" => EquipMask.TrinketOne,
            "cloak" or "cloaks" => EquipMask.Cloak,
            "shirt" or "shirts" => EquipMask.ChestWear,
            "pants" or "breeches" => EquipMask.UpperLegWear,
            "shield" or "shields" => EquipMask.Shield,
            _ => EquipMask.None
        };

        private static DamageType MuleElement(string name) => MuleWord(name) switch
        {
            "slash" or "slashing" => DamageType.Slash,
            "pierce" or "piercing" => DamageType.Pierce,
            "bludgeon" or "bludgeoning" or "bludge" => DamageType.Bludgeon,
            "cold" or "frost" => DamageType.Cold,
            "fire" or "flame" => DamageType.Fire,
            "acid" => DamageType.Acid,
            "electric" or "lightning" => DamageType.Electric,
            "nether" or "void" => DamageType.Nether,
            _ => DamageType.Undef
        };

        private static ImbuedEffectType MuleImbue(string name) => MuleWord(name) switch
        {
            "cs" or "criticalstrike" => ImbuedEffectType.CriticalStrike,
            "cb" or "cripplingblow" => ImbuedEffectType.CripplingBlow,
            "ar" or "armorrending" or "armorrend" => ImbuedEffectType.ArmorRending,
            "slash" => ImbuedEffectType.SlashRending,
            "pierce" => ImbuedEffectType.PierceRending,
            "bludgeon" or "bludge" => ImbuedEffectType.BludgeonRending,
            "acid" => ImbuedEffectType.AcidRending,
            "cold" or "frost" => ImbuedEffectType.ColdRending,
            "electric" or "lightning" => ImbuedEffectType.ElectricRending,
            "fire" or "flame" => ImbuedEffectType.FireRending,
            "nether" => ImbuedEffectType.NetherRending,
            "melee" or "meleedefense" => ImbuedEffectType.MeleeDefense,
            "missile" or "missiledefense" => ImbuedEffectType.MissileDefense,
            "magic" or "magicdefense" => ImbuedEffectType.MagicDefense,
            _ => ImbuedEffectType.Undef
        };

        private static bool SafeMatch(Regex rx, string text)
        {
            try { return text != null && rx.IsMatch(text); }
            catch (RegexMatchTimeoutException) { return false; }
        }

        /// <summary>material:cloth|leather|metal|gem|stone|wood|ceramic (the groups), or any material name or part of one (steel, satin, hide).</summary>
        private static Func<uint, bool> PurgeMaterial(string name)
        {
            switch (name.ToLowerInvariant())
            {
                case "ceramic": return m => m >= 1 && m <= 2;
                case "cloth": return m => m >= 3 && m <= 8;
                case "gem": return m => m >= 9 && m <= 50;
                case "leather": return m => m >= 52 && m <= 55;
                case "metal": return m => m >= 56 && m <= 64;
                case "stone": return m => m >= 65 && m <= 71;
                case "wood": return m => m >= 72 && m <= 77;
            }
            var key = name.Replace(" ", "");
            return m => ((MaterialType)m).ToString().Contains(key, StringComparison.OrdinalIgnoreCase);
        }

        private static double? PurgeWieldLevel(WorldObject wo)
        {
            var pairs = new[] { (PropertyInt.WieldRequirements, PropertyInt.WieldDifficulty), (PropertyInt.WieldRequirements2, PropertyInt.WieldDifficulty2),
                                (PropertyInt.WieldRequirements3, PropertyInt.WieldDifficulty3), (PropertyInt.WieldRequirements4, PropertyInt.WieldDifficulty4) };
            foreach (var (req, diff) in pairs)
                if (wo.GetProperty(req) == (int)WieldRequirement.Level)
                    return wo.GetProperty(diff);
            return null;
        }

        private static Func<WorldObject, bool> PurgeType(string name) => name.ToLowerInvariant() switch
        {
            "armor" => wo => (wo.ItemType & ItemType.Armor) != 0 && !IsPurgeShield(wo),
            "shield" or "shields" => IsPurgeShield,
            "clothing" => wo => (wo.ItemType & ItemType.Clothing) != 0,
            "jewelry" => wo => (wo.ItemType & ItemType.Jewelry) != 0,
            "melee" => wo => (wo.ItemType & ItemType.MeleeWeapon) != 0,
            "missile" => wo => (wo.ItemType & ItemType.MissileWeapon) != 0,
            "caster" or "wand" => wo => (wo.ItemType & ItemType.Caster) != 0,
            "weapon" or "weapons" => wo => (wo.ItemType & (ItemType.MeleeWeapon | ItemType.MissileWeapon | ItemType.Caster)) != 0,
            "salvage" => wo => (wo.ItemType & ItemType.TinkeringMaterial) != 0,
            "gem" or "gems" => wo => (wo.ItemType & ItemType.Gem) != 0,
            "food" => wo => (wo.ItemType & ItemType.Food) != 0,
            "key" or "keys" => wo => (wo.ItemType & ItemType.Key) != 0,
            "manastone" => wo => (wo.ItemType & ItemType.ManaStone) != 0,
            "component" or "components" => wo => (wo.ItemType & ItemType.SpellComponents) != 0,
            "misc" => wo => (wo.ItemType & ItemType.Misc) != 0,
            _ => null
        };

        private static bool IsPurgeShield(WorldObject wo) => wo.IsShield || ((wo.ValidLocations ?? 0) & EquipMask.Shield) != 0;
    }
}
