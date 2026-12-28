using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.Json;

using ACE.Database;
using ACE.DatLoader;
using ACE.Entity;
using ACE.Entity.Enum;
using ACE.Entity.Enum.Properties;
using ACE.Entity.Models;
using ACE.Server.Entity;
using ACE.Server.Entity.Actions;
using ACE.Server.Managers;
using ACE.Server.Network.GameMessages.Messages;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide Target Drudge: an unkillable, non-attacking target for measuring PvP damage.
    /// - A player's attacks on it take the PvP damage path (every pvp_* setting, PK ratings, the PvP damage cap),
    ///   against the armor level, defense skills, damage resist ratings and buffs set with /dummy.
    /// - Each attacker gets a session: a short line every 10 seconds while attacking, and a full report 15 seconds after
    ///   the last hit, which is also saved to training_dummy_session (with every pvp_* setting in effect) for the LAN admin page.
    /// - It heals to full after every hit and gives no skill training.
    /// Its setup is saved in training_dummy by guid, so one placed with @createinst keeps it across restarts.
    /// </summary>
    public class TrainingDummy : Creature
    {
        public const uint DummyWcid = 4290001;

        /// <summary>Dummies in the world, by guid (for changes made on the LAN admin page).</summary>
        public static readonly System.Collections.Concurrent.ConcurrentDictionary<uint, TrainingDummy> Placed = new System.Collections.Concurrent.ConcurrentDictionary<uint, TrainingDummy>();


        public int Armor = 0;
        public int ArmorExtremities = 0; // head, hands and feet
        public int MeleeDef = 0;
        public int MissileDef = 0;
        public int MagicDef = 0;
        // JawnTide: the five ratings are the drudge's totals, exactly as typed on the admin page or copied from a character
        // (what that character's own panel shows). Nothing is added from the worn kit or from buffs: see Creature_Rating.
        public int Dmg = 0;   // damage rating
        public int Drr = 0;   // damage resist rating
        public int Cd = 0;    // critical damage rating
        public int Cdr = 0;   // critical damage resist rating
        public int Pkdr = 0;
        /// <summary>Which defenses the copied character has specialized (1 melee, 2 missile, 4 magic): a specialized
        /// defense adds damage resist rating against that kind of attack, as it does for a player (GetSpecDefenseBonus).</summary>
        public int SpecDefenses = 0;
        public const int SpecMelee = 1, SpecMissile = 2, SpecMagic = 4;
        public List<uint> Buffs = new List<uint>();

        /// <summary>Each worn copy and the guid of the real item it copies (/dummy wear), so the copies come back after a restart.</summary>
        private readonly Dictionary<ObjectGuid, uint> wornFrom = new Dictionary<ObjectGuid, uint>();
        public List<uint> WornSources => wornFrom.Values.ToList();

        private class SourceStats
        {
            public int Attacks, Hits, Misses, Crits;
            public long Damage;
            public uint Min = uint.MaxValue, Max;

            /// <summary>What did the damage: weapon / spell / launcher stats and the attacker's skill, taken at the first attack.</summary>
            public Dictionary<string, object> Info;
            public string Label;
            public readonly Dictionary<string, int> DamageTypes = new Dictionary<string, int>();
        }

        // ---------------------------------------------------------------- weapon stats for the session record

        internal static void AddItemStats(Dictionary<string, object> d, string prefix, WorldObject wo)
        {
            if (wo == null)
                return;

            d[prefix + "name"] = wo.NameWithMaterial ?? wo.Name;
            d[prefix + "wcid"] = wo.WeenieClassId;
            void I(string name, PropertyInt p) { var v = wo.GetProperty(p); if (v != null) d[prefix + name] = v.Value; }
            void F(string name, PropertyFloat p) { var v = wo.GetProperty(p); if (v != null) d[prefix + name] = Math.Round(v.Value, 4); }

            if (wo.WeaponSkill != Skill.None) d[prefix + "skill"] = wo.WeaponSkill.ToString();
            if (wo.W_WeaponType != WeaponType.Undef) d[prefix + "weapon_type"] = wo.W_WeaponType.ToString();
            if (wo.W_AttackType != AttackType.Undef) d[prefix + "attack_type"] = wo.W_AttackType.ToString();
            if (wo.DefaultCombatStyle != null) d[prefix + "combat_style"] = wo.DefaultCombatStyle.ToString();
            if (wo.ImbuedEffect != ImbuedEffectType.Undef) d[prefix + "imbue"] = wo.ImbuedEffect.ToString();
            if (wo.W_DamageType != DamageType.Undef) d[prefix + "damage_type"] = wo.W_DamageType.ToString();
            I("damage", PropertyInt.Damage);
            F("variance", PropertyFloat.DamageVariance);
            F("damage_mod", PropertyFloat.DamageMod);
            F("elemental_damage_mod", PropertyFloat.ElementalDamageMod);
            I("speed", PropertyInt.WeaponTime);
            F("offense", PropertyFloat.WeaponOffense);
            F("melee_defense", PropertyFloat.WeaponDefense);
            F("missile_defense", PropertyFloat.WeaponMissileDefense);
            F("magic_defense", PropertyFloat.WeaponMagicDefense);
            F("crit_frequency", PropertyFloat.CriticalFrequency);
            F("crit_multiplier", PropertyFloat.CriticalMultiplier);
            F("ignore_armor", PropertyFloat.IgnoreArmor);
            if (wo.SlayerCreatureType != null) d[prefix + "slayer"] = wo.SlayerCreatureType.ToString();
            F("slayer_bonus", PropertyFloat.SlayerDamageBonus);
            I("workmanship", PropertyInt.ItemWorkmanship);
            I("tinkers", PropertyInt.NumTimesTinkered);
            I("wield_requirement", PropertyInt.WieldDifficulty);
            if (wo.ProcSpell != null) d[prefix + "cast_on_strike"] = SpellName(wo.ProcSpell.Value);

            var cantrips = wo.Biota.GetKnownSpellsIds(wo.BiotaDatabaseLock);
            if (cantrips.Count > 0) d[prefix + "spells"] = string.Join(", ", cantrips.Select(id => SpellName((uint)id)));

            var buffs = wo.Biota.PropertiesEnchantmentRegistry?.Clone(wo.BiotaDatabaseLock);
            if (buffs != null && buffs.Count > 0) d[prefix + "buffs"] = string.Join(", ", buffs.Select(e => SpellName((uint)e.SpellId)));
        }

        private static void AddSkill(Dictionary<string, object> d, Player p, Skill skill)
        {
            if (skill == Skill.None)
                return;
            var cs = p.GetCreatureSkill(skill, false);
            if (cs == null)
                return;
            d["attacker_skill"] = skill.ToString();
            d["attacker_skill_current"] = cs.Current;
            d["attacker_skill_base"] = cs.Base;
        }

        private class DummySession
        {
            public uint CharacterId;
            public string Name;
            public int Level;
            public DateTime Start, Last, LastReport, LastAttack;
            /// <summary>The weapon (or wand and spell) this session is recording, and the one the session before it recorded.</summary>
            public string Loadout, PreviousLoadout;
            public int Attacks, Hits, Evaded, Resisted, Crits, HitsAtLastReport;
            public long Damage;
            public string Attacker;
            public readonly Dictionary<string, SourceStats> Sources = new Dictionary<string, SourceStats>();
        }

        private readonly object sessionLock = new object();
        private readonly Dictionary<uint, DummySession> sessions = new Dictionary<uint, DummySession>();

        public TrainingDummy(Weenie weenie, ObjectGuid guid) : base(weenie, guid) { Init(); }

        public TrainingDummy(Biota biota) : base(biota) { Init(); }

        private void Init()
        {
            // its own copy of the body parts, so changing its armor doesn't change the cached weenie
            Biota.PropertiesBodyPart = Biota.PropertiesBodyPart.ToDictionary(kv => kv.Key, kv => kv.Value.Clone());
            ApplySetup();
        }

        public override bool EnterWorld()
        {
            if (!base.EnterWorld())
                return false;

            EnsureSetupLoaded();

            return true;
        }

        private bool setupLoaded;

        /// <summary>
        /// Registers the drudge and loads its setup, once per time it's in the world. Called from EnterWorld (a drudge
        /// placed with @create) and from the first heartbeat: a drudge saved with @createinst is loaded with its landblock,
        /// which never calls EnterWorld, so before this it came back with no setup (all zeros) every time its area reloaded,
        /// and the admin page couldn't find it either ("isn't loaded right now").
        /// </summary>
        private void EnsureSetupLoaded()
        {
            Placed[Guid.Full] = this;

            if (setupLoaded)
                return;
            setupLoaded = true;

            LoadSharedSetup();
        }

        // ---------------------------------------------------------------- setup

        /// <summary>
        /// JawnTide: every Target Drudge uses the one setup saved on the LAN admin page (training_dummy row dummy_Guid 0):
        /// armor, defenses, ratings and buffs. Read off the game thread, applied on the drudge's own.
        /// </summary>
        public void LoadSharedSetup()
        {
            DatabaseManager.Shard.MarketEnqueue(() =>
            {
                EnsureSnapshotColumn();   // also the rating columns read just below
                var rows = DatabaseManager.Shard.BaseDatabase.PvpToolsQuery(
                    "SELECT armor, armor_Extremities, melee_Defense, missile_Defense, magic_Defense, damage_Resist_Rating, crit_Damage_Resist_Rating, pk_Damage_Resist_Rating, spells, worn_Items, damage_Rating, crit_Damage_Rating, spec_Defenses FROM training_dummy WHERE dummy_Guid = 0;");
                // JawnTide: a failed read (database busy or restarting) keeps the setup it has and tries again in a minute,
                // instead of loading all zeros
                if (rows == null)
                {
                    log4net.LogManager.GetLogger(typeof(TrainingDummy)).Warn($"[DUMMY] {Name} (0x{Guid}) couldn't read the Target Drudge setup; keeping its current one and retrying in 60 seconds.");
                    var retry = new ActionChain();
                    retry.AddDelaySeconds(60);
                    retry.AddAction(this, () => { if (!IsDestroyed) LoadSharedSetup(); });
                    retry.EnqueueChain();
                    return;
                }

                var r = rows.Count > 0 ? rows[0] : null;

                // the kit: the items a character wore when they were copied, exactly as saved at that moment. It stays until
                // the next copy, whatever happens to the original items
                EnsureSnapshotColumn();
                var saved = DatabaseManager.Shard.BaseDatabase.PvpToolsQuery("SELECT worn_Snapshot FROM training_dummy WHERE dummy_Guid = 0;");
                var kit = DeserializeKit(saved != null && saved.Count > 0 ? saved[0][0]?.ToString() : null);

                // a setup from before kits were saved: the original items, read as last saved, and kept from now on
                if (kit.Count == 0)
                {
                    var ids = ParseIds(r?[9]?.ToString());
                    foreach (var id in ids)
                    {
                        var b = DatabaseManager.Shard.BaseDatabase.GetBiota(id, true);
                        if (b != null)
                            kit.Add(ACE.Database.Adapter.BiotaConverter.ConvertToEntityBiota(b));
                    }
                    if (kit.Count > 0)
                        SaveKitSnapshot(SerializeKit(kit.Select(b => (b, (System.Threading.ReaderWriterLockSlim)null))));
                }

                EnqueueAction(new ActionEventDelegate(() =>
                {
                    if (IsDestroyed)
                        return;
                    Armor = r == null ? 0 : Convert.ToInt32(r[0]);
                    ArmorExtremities = r == null ? 0 : Convert.ToInt32(r[1]);
                    MeleeDef = r == null ? 0 : Convert.ToInt32(r[2]);
                    MissileDef = r == null ? 0 : Convert.ToInt32(r[3]);
                    MagicDef = r == null ? 0 : Convert.ToInt32(r[4]);
                    Drr = r == null ? 0 : Convert.ToInt32(r[5]);
                    Cdr = r == null ? 0 : Convert.ToInt32(r[6]);
                    Pkdr = r == null ? 0 : Convert.ToInt32(r[7]);
                    Dmg = r == null ? 0 : Convert.ToInt32(r[10]);
                    Cd = r == null ? 0 : Convert.ToInt32(r[11]);
                    SpecDefenses = r == null ? 0 : Convert.ToInt32(r[12]);
                    var buffs = TrainingDummy.ParseIds(r?[8]?.ToString());
                    foreach (var old in Buffs.Where(id => !buffs.Contains(id)).ToList())
                    {
                        var en = EnchantmentManager.GetEnchantment(old);
                        if (en != null)
                            EnchantmentManager.Dispel(en);
                    }
                    Buffs = buffs;
                    StripAll();
                    foreach (var b in kit)
                        WearCopy(b, new System.Threading.ReaderWriterLockSlim());
                    if (kit.Count == 0)
                        WearPlainArmor();
                    ApplySetup();
                }));
            });
        }

        /// <summary>True when it wears armor or clothing copied from a player's kit (then hits use the player armor rules).</summary>
        public bool WearsKit => EquippedObjects.Values.Any(e => e is Clothing);

        public class PlayerSnapshot
        {
            public List<uint> Items = new List<uint>();
            public List<uint> Spells = new List<uint>();
            public int Melee, Missile, Magic;
            /// <summary>The character's rating totals, as their own panel shows them, and which defenses are specialized.</summary>
            public int Damage, DamageResist, CritDamage, CritDamageResist, PkDamageResist, SpecDefenses;
            public string Description;
            /// <summary>The worn items themselves, as they are right now (SerializeKit).</summary>
            public string Kit;
        }

        // ---------------------------------------------------------------- the saved kit

        private class KitItem
        {
            public uint Id { get; set; }
            public uint Wcid { get; set; }
            public Dictionary<int, int> Int { get; set; }
            public Dictionary<int, long> Int64 { get; set; }
            public Dictionary<int, bool> Bool { get; set; }
            public Dictionary<int, double> Float { get; set; }
            public Dictionary<int, string> String { get; set; }
            public Dictionary<int, uint> DID { get; set; }
            public List<int> Spells { get; set; }
        }

        /// <summary>
        /// JawnTide: the worn items of a copied character, saved with the drudge setup (training_dummy.worn_Snapshot) so the
        /// drudges keep exactly what was copied until the next copy. Before this they re-read the original items every time
        /// they loaded, so changing or destroying an original changed the drudges, or left them in the plain typed armor.
        /// Holds what WearCopy uses: every int, int64, bool, float, string and data id property, and the item's spells.
        /// </summary>
        public static string SerializeKit(IEnumerable<(ACE.Entity.Models.Biota biota, System.Threading.ReaderWriterLockSlim rwLock)> items)
        {
            var list = new List<KitItem>();
            foreach (var (b, rwLock) in items)
            {
                if (b == null)
                    continue;
                rwLock?.EnterReadLock();
                try
                {
                    list.Add(new KitItem
                    {
                        Id = b.Id,
                        Wcid = b.WeenieClassId,
                        Int = b.PropertiesInt?.ToDictionary(kv => (int)kv.Key, kv => kv.Value),
                        Int64 = b.PropertiesInt64?.ToDictionary(kv => (int)kv.Key, kv => kv.Value),
                        Bool = b.PropertiesBool?.ToDictionary(kv => (int)kv.Key, kv => kv.Value),
                        Float = b.PropertiesFloat?.ToDictionary(kv => (int)kv.Key, kv => kv.Value),
                        String = b.PropertiesString?.ToDictionary(kv => (int)kv.Key, kv => kv.Value),
                        DID = b.PropertiesDID?.ToDictionary(kv => (int)kv.Key, kv => kv.Value),
                        Spells = b.PropertiesSpellBook?.Keys.ToList(),
                    });
                }
                finally
                {
                    rwLock?.ExitReadLock();
                }
            }
            return list.Count == 0 ? null : JsonSerializer.Serialize(list);
        }

        /// <summary>The saved kit as item records WearCopy can put on. Empty when there is none or it can't be read.</summary>
        public static List<ACE.Entity.Models.Biota> DeserializeKit(string json)
        {
            var kit = new List<ACE.Entity.Models.Biota>();
            if (string.IsNullOrWhiteSpace(json))
                return kit;
            try
            {
                foreach (var it in JsonSerializer.Deserialize<List<KitItem>>(json) ?? new List<KitItem>())
                {
                    if (it == null || it.Wcid == 0)
                        continue;
                    kit.Add(new ACE.Entity.Models.Biota
                    {
                        Id = it.Id,
                        WeenieClassId = it.Wcid,
                        PropertiesInt = it.Int?.ToDictionary(kv => (PropertyInt)kv.Key, kv => kv.Value),
                        PropertiesInt64 = it.Int64?.ToDictionary(kv => (PropertyInt64)kv.Key, kv => kv.Value),
                        PropertiesBool = it.Bool?.ToDictionary(kv => (PropertyBool)kv.Key, kv => kv.Value),
                        PropertiesFloat = it.Float?.ToDictionary(kv => (PropertyFloat)kv.Key, kv => kv.Value),
                        PropertiesString = it.String?.ToDictionary(kv => (PropertyString)kv.Key, kv => kv.Value),
                        PropertiesDID = it.DID?.ToDictionary(kv => (PropertyDataId)kv.Key, kv => kv.Value),
                        PropertiesSpellBook = it.Spells?.Distinct().ToDictionary(id => id, id => 2.0f),
                    });
                }
            }
            catch (Exception ex)
            {
                log4net.LogManager.GetLogger(typeof(TrainingDummy)).Error($"[DUMMY] The saved Target Drudge kit could not be read: {ex.Message}");
                kit.Clear();
            }
            return kit;
        }

        private static int snapshotColumnChecked;

        /// <summary>Adds the worn_Snapshot column and the rating columns if the database updates have not been applied.
        /// Once per server run.</summary>
        public static void EnsureSnapshotColumn()
        {
            if (System.Threading.Interlocked.Exchange(ref snapshotColumnChecked, 1) != 0)
                return;
            DatabaseManager.Shard.BaseDatabase.PvpToolsExecute("ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `worn_Snapshot` MEDIUMTEXT NULL;");
            DatabaseManager.Shard.BaseDatabase.PvpToolsExecute("ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `damage_Rating` INT NOT NULL DEFAULT 0;");
            DatabaseManager.Shard.BaseDatabase.PvpToolsExecute("ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `crit_Damage_Rating` INT NOT NULL DEFAULT 0;");
            DatabaseManager.Shard.BaseDatabase.PvpToolsExecute("ALTER TABLE `training_dummy` ADD COLUMN IF NOT EXISTS `spec_Defenses` INT NOT NULL DEFAULT 0;");
        }

        /// <summary>Saves (or with null, clears) the kit every drudge wears. Call off the game thread.</summary>
        public static void SaveKitSnapshot(string json)
        {
            EnsureSnapshotColumn();
            DatabaseManager.Shard.BaseDatabase.PvpToolsExecute("UPDATE training_dummy SET worn_Snapshot = @k WHERE dummy_Guid = 0;", ("@k", (object)json ?? DBNull.Value));
        }

        /// <summary>The kit for a list of item guids, read from the database as last saved (a character who is offline).</summary>
        public static string SerializeKitFromDatabase(IEnumerable<uint> ids)
        {
            var items = new List<(ACE.Entity.Models.Biota, System.Threading.ReaderWriterLockSlim)>();
            foreach (var id in ids)
            {
                var b = DatabaseManager.Shard.BaseDatabase.GetBiota(id, true);
                if (b != null)
                    items.Add((ACE.Database.Adapter.BiotaConverter.ConvertToEntityBiota(b), null));
            }
            return SerializeKit(items);
        }

        /// <summary>
        /// What a player has on right now (call on the player's thread): the armor, underclothes, jewelry and cloak they
        /// wear, every beneficial spell active on them and on those items (their buffs, Impenetrability and banes; not the
        /// items' own cantrips, which the copies bring themselves) and their unbuffed defense skills.
        /// </summary>
        public static PlayerSnapshot SnapshotPlayer(Player p)
        {
            var shot = new PlayerSnapshot();
            var worn = p.EquippedObjects.Values.Where(i =>
            {
                var loc = i.CurrentWieldedLocation ?? EquipMask.None;
                return (loc & WearableSlots) != 0 && (loc & ~WearableSlots) == 0;
            }).ToList();
            var wornGuids = new HashSet<uint>(worn.Select(i => i.Guid.Full));
            shot.Items = worn.Select(i => i.Guid.Full).ToList();
            shot.Kit = SerializeKit(worn.Select(i => (i.Biota, i.BiotaDatabaseLock)));

            void Take(WorldObject from, Func<ACE.Entity.Models.PropertiesEnchantmentRegistry, bool> keep)
            {
                if (from.Biota.PropertiesEnchantmentRegistry == null)
                    return;
                foreach (var en in ACE.Entity.Models.PropertiesEnchantmentRegistryExtensions.Clone(from.Biota.PropertiesEnchantmentRegistry, from.BiotaDatabaseLock))
                {
                    var id = (uint)en.SpellId;
                    if (shot.Spells.Contains(id) || !keep(en))
                        continue;
                    var spell = new Spell(id);
                    if (spell.NotFound || !spell.IsBeneficial || id == (uint)SpellId.Vitae)
                        continue;
                    shot.Spells.Add(id);
                }
            }

            // the player's own buffs (not the cantrips their worn items put on them: the copies cast those)
            Take(p, en => !wornGuids.Contains(en.CasterObjectId));
            // buffs on their armor: Impenetrability, banes (not each item's own cantrips)
            foreach (var item in worn)
                Take(item, en => en.CasterObjectId != item.Guid.Full);

            shot.Melee = (int)p.GetCreatureSkill(Skill.MeleeDefense).Base;
            shot.Missile = (int)p.GetCreatureSkill(Skill.MissileDefense).Base;
            shot.Magic = (int)p.GetCreatureSkill(Skill.MagicDefense).Base;

            // their ratings, as their own character panel shows them: gear, augmentations, luminance and buffs all counted.
            // Left out: debuffs on them at this moment (a void damage-over-time spell lowers damage resist, Weakness lowers
            // damage), and the specialized-defense bonus, which depends on the kind of attack and is added per hit
            shot.Damage = p.GetDamageRating() + p.EnchantmentManager.GetRating(PropertyInt.WeaknessRating);
            shot.DamageResist = p.GetDamageResistRating(null, false);
            shot.CritDamage = p.GetCritDamageRating();
            shot.CritDamageResist = p.GetCritDamageResistRating();
            shot.PkDamageResist = p.GetPKDamageResistRating();
            bool Spec(Skill skill) => p.GetCreatureSkill(skill).AdvancementClass == SkillAdvancementClass.Specialized;
            shot.SpecDefenses = (Spec(Skill.MeleeDefense) ? SpecMelee : 0) | (Spec(Skill.MissileDefense) ? SpecMissile : 0) | (Spec(Skill.MagicDefense) ? SpecMagic : 0);

            var desc = $"Copy of {p.Name} at {DateTime.UtcNow:yyyy-MM-dd HH:mm} UTC: wearing {string.Join(", ", worn.Select(i => i.Name))}; " +
                       $"defenses {shot.Melee}/{shot.Missile}/{shot.Magic} unbuffed{DescribeSpec(shot.SpecDefenses)}; " +
                       $"ratings: damage {shot.Damage}, damage resist {shot.DamageResist}, crit damage {shot.CritDamage}, crit damage resist {shot.CritDamageResist}, PK damage resist {shot.PkDamageResist}; " +
                       $"buffs: {string.Join(", ", shot.Spells.Select(SpellName))}";
            shot.Description = desc.Length > 2000 ? desc.Substring(0, 2000) : desc;
            return shot;
        }

        /// <summary>", specialized: melee, magic" for the description, or nothing.</summary>
        public static string DescribeSpec(int spec)
        {
            var names = new List<string>();
            if ((spec & SpecMelee) != 0) names.Add("melee");
            if ((spec & SpecMissile) != 0) names.Add("missile");
            if ((spec & SpecMagic) != 0) names.Add("magic");
            return names.Count == 0 ? "" : $" (specialized: {string.Join(", ", names)})";
        }

        /// <summary>After the admin page saves the setup: every placed drudge reloads it.</summary>
        public static int ReloadAllShared()
        {
            var n = 0;
            foreach (var d in Placed.Values)
                if (d.CurrentLandblock != null && !d.IsDestroyed)
                {
                    d.LoadSharedSetup();
                    n++;
                }
            return n;
        }

        /// <summary>Applies armor, defenses and ratings (buffs are kept up by the heartbeat).</summary>
        public void ApplySetup()
        {
            foreach (var (key, part) in Biota.PropertiesBodyPart)
            {
                var al = IsExtremity(key) ? ArmorExtremities : Armor;
                part.BaseArmor = al;
                part.ArmorVsSlash = part.ArmorVsPierce = part.ArmorVsBludgeon = part.ArmorVsCold = part.ArmorVsFire = part.ArmorVsAcid = part.ArmorVsElectric = part.ArmorVsNether = al;
            }

            SetDefense(Skill.MeleeDefense, MeleeDef, (SpecDefenses & SpecMelee) != 0);
            SetDefense(Skill.MissileDefense, MissileDef, (SpecDefenses & SpecMissile) != 0);
            SetDefense(Skill.MagicDefense, MagicDef, (SpecDefenses & SpecMagic) != 0);

            // kept on the properties too, but hits read the five fields themselves (Creature_Rating), so the drudge's
            // ratings are exactly these numbers whatever it wears
            DamageRating = Dmg;
            DamageResistRating = Drr;
            CritDamageRating = Cd;
            CritDamageResistRating = Cdr;
            PKDamageResistRating = Pkdr;

            RefreshBuffs();
        }

        public static bool IsExtremity(CombatBodyPart part) => part == CombatBodyPart.Head || part == CombatBodyPart.Hand || part == CombatBodyPart.Foot;

        /// <summary>Sets a defense skill's unbuffed value (the part from attributes is taken off), trained or specialized.</summary>
        private void SetDefense(Skill skill, int value, bool specialized = false)
        {
            var cs = GetCreatureSkill(skill);
            cs.AdvancementClass = specialized ? SkillAdvancementClass.Specialized : SkillAdvancementClass.Trained;
            cs.InitLevel = 0;
            var fromAttributes = (int)cs.Base;
            cs.InitLevel = (uint)Math.Max(0, value - fromAttributes);
        }

        public uint DefenseBase(Skill skill) => GetCreatureSkill(skill).Base;
        public uint DefenseCurrent(Skill skill) => GetCreatureSkill(skill).Current;

        /// <summary>Casts any configured buff it doesn't have (they wear off like any buff).</summary>
        public void RefreshBuffs()
        {
            if (CurrentLandblock == null)
                return;

            foreach (var id in Buffs)
            {
                var spell = new Spell(id);
                if (spell.NotFound)
                    continue;

                if (spell.IsImpenBaneType)
                {
                    // armor spells (Impenetrability, banes) go on every piece of armor/clothing it wears, like on a player
                    foreach (var item in WornItems())
                        if (!item.EnchantmentManager.HasSpell(id))
                            CreateEnchantment(item, this, null, spell);
                }
                else if (!EnchantmentManager.HasSpell(id))
                    CreateEnchantment(this, this, null, spell);
            }
        }

        public static List<uint> ParseIds(string csv) =>
            (csv ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries).Select(s => uint.TryParse(s, out var id) ? id : 0).Where(id => id != 0).ToList();

        // ---------------------------------------------------------------- worn items

        /// <summary>Slots a copied item may take: armor, underclothes, jewelry, cloak. Not weapons, shields or held items
        /// (a shield only counts in combat mode, and the dummy never enters it).</summary>
        public const EquipMask WearableSlots = EquipMask.HeadWear | EquipMask.ChestWear | EquipMask.AbdomenWear | EquipMask.UpperArmWear | EquipMask.LowerArmWear |
            EquipMask.HandWear | EquipMask.UpperLegWear | EquipMask.LowerLegWear | EquipMask.FootWear | EquipMask.ChestArmor | EquipMask.AbdomenArmor |
            EquipMask.UpperArmArmor | EquipMask.LowerArmArmor | EquipMask.UpperLegArmor | EquipMask.LowerLegArmor | EquipMask.NeckWear | EquipMask.WristWearLeft |
            EquipMask.WristWearRight | EquipMask.FingerWearLeft | EquipMask.FingerWearRight | EquipMask.TrinketOne | EquipMask.Cloak | EquipMask.SigilOne |
            EquipMask.SigilTwo | EquipMask.SigilThree;

        /// <summary>Underclothes: shirts and pants (chest, abdomen, arm and leg wear slots only).</summary>
        public const EquipMask UnderclothesSlots = EquipMask.ChestWear | EquipMask.AbdomenWear | EquipMask.UpperArmWear | EquipMask.LowerArmWear | EquipMask.UpperLegWear | EquipMask.LowerLegWear;

        public static bool CanCopy(WorldObject item, bool underclothesOnly)
        {
            var loc = item.CurrentWieldedLocation ?? EquipMask.None;
            if (loc == EquipMask.None || (loc & ~WearableSlots) != 0)
                return false;
            return !underclothesOnly || (loc & ~UnderclothesSlots) == 0;
        }

        public List<WorldObject> WornItems() => EquippedObjects.Values.ToList();

        /// <summary>Puts on a copy of an item (every property and spell of the original, so its armor level, resistances,
        /// ratings and cantrips all count). The copy is not saved; the original's guid is kept in WornSources.</summary>
        public bool WearCopy(ACE.Entity.Models.Biota src, System.Threading.ReaderWriterLockSlim srcLock)
        {
            var copy = Factories.WorldObjectFactory.CreateNewWorldObject(src.WeenieClassId);
            if (copy == null)
                return false;

            var sourceGuid = src.Id;

            EquipMask loc;
            srcLock.EnterReadLock();
            try
            {
                if (src.PropertiesInt != null)
                    foreach (var kv in src.PropertiesInt)
                        copy.SetProperty(kv.Key, kv.Value);
                if (src.PropertiesInt64 != null)
                    foreach (var kv in src.PropertiesInt64)
                        copy.SetProperty(kv.Key, kv.Value);
                if (src.PropertiesBool != null)
                    foreach (var kv in src.PropertiesBool)
                        copy.SetProperty(kv.Key, kv.Value);
                if (src.PropertiesFloat != null)
                    foreach (var kv in src.PropertiesFloat)
                        copy.SetProperty(kv.Key, kv.Value);
                if (src.PropertiesString != null)
                    foreach (var kv in src.PropertiesString)
                        copy.SetProperty(kv.Key, kv.Value);
                if (src.PropertiesDID != null)
                    foreach (var kv in src.PropertiesDID)
                        copy.SetProperty(kv.Key, kv.Value);
                if (src.PropertiesSpellBook != null)
                    foreach (var spellId in src.PropertiesSpellBook.Keys)
                        copy.Biota.GetOrAddKnownSpell(spellId, copy.BiotaDatabaseLock, out _);

                loc = (EquipMask)(src.PropertiesInt != null && src.PropertiesInt.TryGetValue(PropertyInt.CurrentWieldedLocation, out var l) ? l : 0);
            }
            finally
            {
                srcLock.ExitReadLock();
            }

            copy.RemoveProperty(PropertyInt.CurrentWieldedLocation);

            // whatever it already wears in those slots comes off first. Armor and clothing clash by what they cover
            // (ClothingPriority), like on a player: a shirt and pants both list the abdomen slot but can be worn together,
            // so going by the slot alone took the shirt off when the pants went on.
            foreach (var old in WornItems().Where(w => copy is Clothing && w is Clothing
                    ? ((w.ClothingPriority ?? 0) & (copy.ClothingPriority ?? 0)) != 0
                    : ((w.CurrentWieldedLocation ?? EquipMask.None) & loc) != 0).ToList())
                TakeOff(old);

            if (loc == EquipMask.None || !TryWieldObject(copy, loc))
            {
                copy.Destroy();
                return false;
            }

            wornFrom[copy.Guid] = sourceGuid;
            return true;
        }

        /// <summary>
        /// JawnTide: with no copied kit, the two armor numbers from the admin page are worn as plain armor, one piece per
        /// body part (head, hands and feet take the extremities number), so hits use the player armor rules: Impenetrability
        /// and banes land on the pieces, Armor Self adds on top, and hollow, imperil and armor rending scale as in PvP.
        /// Every resistance on the pieces is 1.0. Underclothes are always part of it (armor level 0 unless the setting says otherwise). Not saved; nothing is worn when both numbers are 0.
        /// </summary>
        public void WearPlainArmor()
        {
            var under = (int)PropertyManager.GetLong("target_drudge_underclothes_armor").Item;
            if (Armor <= 0 && ArmorExtremities <= 0)
                return;

            var pieces = new (string Name, uint Wcid, EquipMask Slot, CoverageMask Covers, int Level)[]
            {
                // underclothes (target_drudge_underclothes_armor): one more layer under the body armor, with its own Impenetrability
                ("Underclothes", 39, EquipMask.ChestWear | EquipMask.AbdomenWear | EquipMask.UpperArmWear | EquipMask.LowerArmWear | EquipMask.UpperLegWear | EquipMask.LowerLegWear,
                    CoverageMask.UnderwearChest | CoverageMask.UnderwearAbdomen | CoverageMask.UnderwearUpperArms | CoverageMask.UnderwearLowerArms | CoverageMask.UnderwearUpperLegs | CoverageMask.UnderwearLowerLegs, under),
                ("Head", 45, EquipMask.HeadWear, CoverageMask.Head, ArmorExtremities),
                ("Hands", 56, EquipMask.HandWear, CoverageMask.Hands, ArmorExtremities),
                ("Feet", 115, EquipMask.FootWear, CoverageMask.Feet, ArmorExtremities),
                ("Chest", 39, EquipMask.ChestArmor, CoverageMask.OuterwearChest, Armor),
                ("Abdomen", 39, EquipMask.AbdomenArmor, CoverageMask.OuterwearAbdomen, Armor),
                ("Upper Arms", 39, EquipMask.UpperArmArmor, CoverageMask.OuterwearUpperArms, Armor),
                ("Lower Arms", 39, EquipMask.LowerArmArmor, CoverageMask.OuterwearLowerArms, Armor),
                ("Upper Legs", 39, EquipMask.UpperLegArmor, CoverageMask.OuterwearUpperLegs, Armor),
                ("Lower Legs", 39, EquipMask.LowerLegArmor, CoverageMask.OuterwearLowerLegs, Armor),
            };

            foreach (var piece in pieces)
            {
                // underclothes are always worn, even at armor level 0: Impenetrability and banes on them still count
                if (piece.Level <= 0 && piece.Name != "Underclothes")
                    continue;
                var wo = Factories.WorldObjectFactory.CreateNewWorldObject(piece.Wcid);
                if (!(wo is Clothing))
                {
                    wo?.Destroy();
                    log4net.LogManager.GetLogger(typeof(TrainingDummy)).Warn($"[DUMMY] {Name} couldn't make its plain {piece.Name} armor (weenie {piece.Wcid}).");
                    continue;
                }

                wo.Name = $"Target Drudge Armor ({piece.Name})";
                wo.SetProperty(PropertyInt.ArmorLevel, Math.Max(0, piece.Level));
                wo.SetProperty(PropertyInt.ClothingPriority, (int)piece.Covers);
                wo.SetProperty(PropertyInt.ValidLocations, (int)piece.Slot);
                foreach (var resist in new[] { PropertyFloat.ArmorModVsSlash, PropertyFloat.ArmorModVsPierce, PropertyFloat.ArmorModVsBludgeon, PropertyFloat.ArmorModVsCold,
                    PropertyFloat.ArmorModVsFire, PropertyFloat.ArmorModVsAcid, PropertyFloat.ArmorModVsElectric, PropertyFloat.ArmorModVsNether })
                    wo.SetProperty(resist, 1.0);

                if (!TryWieldObject(wo, piece.Slot))
                {
                    wo.Destroy();
                    log4net.LogManager.GetLogger(typeof(TrainingDummy)).Warn($"[DUMMY] {Name} couldn't put on its plain {piece.Name} armor.");
                }
            }
        }

        private void TakeOff(WorldObject item)
        {
            wornFrom.Remove(item.Guid);
            if (TryDequipObject(item.Guid, out var wo, out _))
                wo.Destroy();
        }

        /// <summary>Takes off and deletes the worn copies in these slots (all of them when null).</summary>
        public int Strip(EquipMask? slots = null)
        {
            var items = WornItems().Where(w => slots == null || ((w.CurrentWieldedLocation ?? EquipMask.None) & slots.Value) != 0).ToList();
            foreach (var item in items)
                TakeOff(item);
            return items.Count;
        }

        public string DescribeWorn()
        {
            var items = WornItems();
            if (items.Count == 0)
                return "nothing";
            return string.Join(", ", items.Select(i => $"{i.Name}{(i.ArmorLevel > 0 ? $" (AL {i.ArmorLevel})" : "")}")) +
                   $"; gear ratings: damage resist {GetEquippedItemsRatingSum(PropertyInt.GearDamageResist)}, crit damage resist {GetEquippedItemsRatingSum(PropertyInt.GearCritDamageResist)}, " +
                   $"crit resist {GetEquippedItemsRatingSum(PropertyInt.GearCritResist)}, PK damage resist {GetEquippedItemsRatingSum(PropertyInt.GearPKDamageResistRating)}";
        }

        public int StripAll() => Strip(null);

        public void SaveSetup()
        {
            var guid = Guid.Full;
            var (armor, ext, mel, mis, mag, drr, cdr, pkdr, spells) = (Armor, ArmorExtremities, MeleeDef, MissileDef, MagicDef, Drr, Cdr, Pkdr, string.Join(",", Buffs));
            var (dmg, cd, spec) = (Dmg, Cd, SpecDefenses);
            var worn = string.Join(",", WornSources);
            var description = DescribeSetup();
            if (description.Length > 2000) description = description.Substring(0, 2000);

            DatabaseManager.Shard.MarketEnqueue(() =>
            {
                EnsureSnapshotColumn();
                DatabaseManager.Shard.BaseDatabase.PvpToolsExecute(
                @"INSERT INTO training_dummy (dummy_Guid, armor, armor_Extremities, melee_Defense, missile_Defense, magic_Defense, damage_Resist_Rating, crit_Damage_Resist_Rating, pk_Damage_Resist_Rating, damage_Rating, crit_Damage_Rating, spec_Defenses, spells, worn_Items, description, updated_At)
                  VALUES (@g, @a, @x, @me, @mi, @ma, @d, @c, @p, @dm, @cd, @sp, @s, @w, @desc, @t)
                  ON DUPLICATE KEY UPDATE armor = @a, armor_Extremities = @x, melee_Defense = @me, missile_Defense = @mi, magic_Defense = @ma, damage_Resist_Rating = @d,
                      crit_Damage_Resist_Rating = @c, pk_Damage_Resist_Rating = @p, damage_Rating = @dm, crit_Damage_Rating = @cd, spec_Defenses = @sp, spells = @s, worn_Items = @w, description = @desc, updated_At = @t;",
                ("@g", guid), ("@a", armor), ("@x", ext), ("@me", mel), ("@mi", mis), ("@ma", mag), ("@d", drr), ("@c", cdr), ("@p", pkdr), ("@dm", dmg), ("@cd", cd), ("@sp", spec), ("@s", spells), ("@w", worn), ("@desc", description), ("@t", DateTime.UtcNow));
            });
        }

        /// <summary>Spells from a comma-separated list of names, ids and presets (pvp7, pvp8, armor7, armor8).</summary>
        public static List<uint> ResolveBuffs(string text, List<string> missing)
        {
            var ids = new List<uint>();
            foreach (var part in (text ?? "").Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries))
            {
                var names = ACE.Server.Command.Handlers.TrainingDummyCommands.Preset(part) ?? new[] { part };
                foreach (var n in names)
                {
                    var id = FindSpell(n);
                    if (id == null) missing.Add(n);
                    else if (!ids.Contains(id.Value)) ids.Add(id.Value);
                }
            }
            return ids;
        }

        /// <summary>A change from the LAN admin page (on this dummy's thread). Returns what happened.</summary>
        public string ApplyWebRequest(JsonElement req, List<uint> buffs, bool replaceBuffs)
        {
            int Int(string name, int current) => req.TryGetProperty(name, out var v) && v.TryGetInt32(out var i) && i >= 0 ? i : current;

            Armor = Int("armor", Armor);
            ArmorExtremities = Int("armor_extremities", ArmorExtremities);
            MeleeDef = Int("melee_defense", MeleeDef);
            MissileDef = Int("missile_defense", MissileDef);
            MagicDef = Int("magic_defense", MagicDef);
            Dmg = Int("damage_rating", Dmg);
            Drr = Int("damage_resist_rating", Drr);
            Cd = Int("crit_damage_rating", Cd);
            Cdr = Int("crit_damage_resist_rating", Cdr);
            Pkdr = Int("pk_damage_resist_rating", Pkdr);

            if (buffs != null)
            {
                if (replaceBuffs)
                {
                    foreach (var id in Buffs.Where(b => !buffs.Contains(b)).ToList())
                    {
                        var e = EnchantmentManager.GetEnchantment(id);
                        if (e != null) EnchantmentManager.Remove(e);
                        foreach (var item in WornItems())
                        {
                            var ie = item.EnchantmentManager.GetEnchantment(id);
                            if (ie != null) item.EnchantmentManager.Remove(ie);
                        }
                    }
                    Buffs = buffs;
                }
                else
                    foreach (var id in buffs.Where(b => !Buffs.Contains(b)))
                        Buffs.Add(id);
            }

            var worn = req.TryGetProperty("worn", out var w) ? w.GetString() : "keep";
            if (worn == "strip") StripAll();
            else if (worn == "strip_under") Strip(UnderclothesSlots);

            if (req.TryGetProperty("clean", out var c) && c.ValueKind == JsonValueKind.True)
                EnchantmentManager.RemoveAllBadEnchantments();

            ApplySetup();
            SaveSetup();
            return "applied";
        }

        public static string SpellName(uint id) => new Spell(id) is var s && !s.NotFound ? s.Name : $"spell {id}";

        /// <summary>What a player sees in chat when they ID it: buffed armor level per body part, defenses and active buffs.</summary>
        public string DescribeForAppraisal()
        {
            // per body part: the worn pieces' own armor levels (what hollow weapons go against), and that plus every magical
            // source: Impenetrability on each piece and the Armor Self style buffs and armor cantrips on the drudge itself
            var body = EnchantmentManager.GetBodyArmorMod();
            var kitted = WearsKit;
            (int Plain, int Buffed) Part(CombatBodyPart part)
            {
                var plain = !kitted && Biota.PropertiesBodyPart.TryGetValue(part, out var bp) ? bp.BaseArmor : 0;
                var magic = body;
                var covers = BodyParts.GetCoverageMask(part);
                foreach (var layer in EquippedObjects.Values.Where(e => e is Clothing && ((e.ClothingPriority ?? 0) & covers) != 0))
                {
                    plain += layer.GetProperty(PropertyInt.ArmorLevel) ?? 0;
                    magic += layer.EnchantmentManager.GetArmorMod();
                }
                return (plain, Math.Max(0, plain + magic));
            }
            var parts = new[] { ("head", CombatBodyPart.Head), ("chest", CombatBodyPart.Chest), ("abdomen", CombatBodyPart.Abdomen), ("upper arm", CombatBodyPart.UpperArm),
                ("lower arm", CombatBodyPart.LowerArm), ("hands", CombatBodyPart.Hand), ("upper leg", CombatBodyPart.UpperLeg), ("lower leg", CombatBodyPart.LowerLeg),
                ("feet", CombatBodyPart.Foot) }.Select(x => (x.Item1, Part(x.Item2))).ToList();
            // what a hit goes against: each piece's (armor + Impenetrability) times its resistance with banes (2.0 at most),
            // added up over the layers; the Armor Self style buffs then add on top, not multiplied
            string InHit(CombatBodyPart part)
            {
                if (!kitted)
                    return "-";
                var covers = BodyParts.GetCoverageMask(part);
                var layers = EquippedObjects.Values.Where(e => e is Clothing && ((e.ClothingPriority ?? 0) & covers) != 0).ToList();
                var totals = new[] { DamageType.Slash, DamageType.Pierce, DamageType.Bludgeon, DamageType.Cold, DamageType.Fire, DamageType.Acid, DamageType.Electric }
                    .Select(t => (int)Math.Round(layers.Sum(l => GetArmorMod(l, t, false)))).ToList();
                return totals.Min() == totals.Max() ? totals[0].ToString() : $"{totals.Min()} to {totals.Max()}";
            }
            var inHit = string.Join(", ", new[] { ("head", CombatBodyPart.Head), ("chest", CombatBodyPart.Chest), ("abdomen", CombatBodyPart.Abdomen), ("upper arm", CombatBodyPart.UpperArm),
                ("lower arm", CombatBodyPart.LowerArm), ("hands", CombatBodyPart.Hand), ("upper leg", CombatBodyPart.UpperLeg), ("lower leg", CombatBodyPart.LowerLeg),
                ("feet", CombatBodyPart.Foot) }.Select(x => $"{x.Item1} {InHit(x.Item2)}"));
            var active = Buffs.Where(id => EnchantmentManager.GetEnchantment(id) != null).Select(SpellName).ToList();
            return $"{Name} armor, unbuffed (what hollow hits): {string.Join(", ", parts.Select(x => $"{x.Item1} {x.Item2.Plain}"))}. " +
                   $"Armor, fully buffed (worn pieces, Impenetrability on each, Armor Self and armor cantrips {body:+0;-0;0}): {string.Join(", ", parts.Select(x => $"{x.Item1} {x.Item2.Buffed}"))}. " +
                   $"Physical armor in a hit (each layer's armor + Impenetrability, times its resistance with banes; Armor Self {body:+0;-0;0} adds on top): {inHit}. " +
                   $"Defense (buffed): melee {DefenseCurrent(Skill.MeleeDefense)}, missile {DefenseCurrent(Skill.MissileDefense)}, magic {DefenseCurrent(Skill.MagicDefense)}. " +
                   $"Ratings: damage {Dmg}, damage resist {Drr}{DescribeSpecBonus()}, crit damage {Cd}, crit damage resist {Cdr}, PK damage resist {Pkdr}. " +
                   $"Buffs on it: {(active.Count == 0 ? "none" : string.Join(", ", active))}.";
        }

        public string DescribeSetup()
        {
            var buffs = Buffs.Count == 0 ? "none" : string.Join(", ", Buffs.Select(SpellName));
            // with a copied kit on, the armor is the kit's own pieces: the two typed numbers are not worn
            var armor = wornFrom.Count > 0 ? "armor from the copied kit" : $"armor {Armor} (head, hands, feet {ArmorExtremities})";
            return $"{armor}, melee defense {MeleeDef}, missile defense {MissileDef}, magic defense {MagicDef}, " +
                   $"damage rating {Dmg}, damage resist rating {Drr}{DescribeSpecBonus()}, crit damage rating {Cd}, crit damage resist rating {Cdr}, PK damage resist rating {Pkdr}; wearing: {DescribeWorn()}; buffs: {buffs}";
        }

        /// <summary>" (+6 vs melee, +7 vs magic from specialized defenses)" or nothing.</summary>
        private string DescribeSpecBonus()
        {
            var parts = new List<string>();
            foreach (var (type, name) in new[] { (CombatType.Melee, "melee"), (CombatType.Missile, "missile"), (CombatType.Magic, "magic") })
            {
                var bonus = GetSpecDefenseBonus(type);
                if (bonus > 0) parts.Add($"+{bonus} vs {name}");
            }
            return parts.Count == 0 ? "" : $" ({string.Join(", ", parts)} from specialized defenses)";
        }

        /// <summary>Finds a spell by id or exact name (case does not matter).</summary>
        public static uint? FindSpell(string text)
        {
            text = text.Trim();
            if (uint.TryParse(text, out var id))
                return new Spell(id).NotFound ? null : id;

            // SpellId names too (e.g. Impenetrability8)
            if (Enum.TryParse<SpellId>(text, true, out var named) && !int.TryParse(text, out _) && !new Spell((uint)named).NotFound)
                return (uint)named;

            foreach (var kv in DatManager.PortalDat.SpellTable.Spells)
                if (string.Equals(kv.Value.Name, text, StringComparison.OrdinalIgnoreCase))
                    return kv.Key;

            return null;
        }

        // ---------------------------------------------------------------- recording

        /// <summary>The session an attack belongs to. A different weapon (or wand and spell) than the session is recording
        /// closes that session on the spot, saved the same as the 15 second timeout would, and starts a new one: one weapon
        /// per session, so each gets its own damage per second. Returns null for a stray hit from the weapon just put away
        /// (an arrow or spell still in the air), which is not recorded.</summary>
        private DummySession SessionFor(Player p, string loadout, bool joinOnly = false)
        {
            var now = DateTime.UtcNow;
            sessions.TryGetValue(p.Guid.Full, out var s);

            var split = PropertyManager.GetBool("target_drudge_split_sessions").Item;
            if (split && s != null && loadout == s.PreviousLoadout && loadout != s.Loadout && (now - s.Start).TotalSeconds < 4)
                return null;

            // joinOnly: a spell that is not the attacker's own cast (a weapon's cast-on-strike) goes into the session as it is
            if (joinOnly)
                loadout = null;

            string previous = null;
            if (split && s != null && loadout != null && s.Loadout != null && s.Loadout != loadout)
            {
                previous = s.Loadout;
                sessions.Remove(p.Guid.Full);
                Finish(s);
                s = null;
            }

            if (s == null)
            {
                s = new DummySession { CharacterId = p.Guid.Full, Name = p.Name, Level = p.Level ?? 0, Start = now, LastReport = now, LastAttack = now, PreviousLoadout = previous };
                sessions[p.Guid.Full] = s;
                if (previous == null)
                    p.Session?.Network.EnqueueSend(new GameMessageSystemChat($"[{Name}] Recording your damage. Each weapon gets its own session: switching weapons saves the one before. Report 15 seconds after your last hit, or /dummy next.", ChatMessageType.Broadcast));
            }

            if (loadout != null && s.Loadout == null)
                s.Loadout = loadout;
            s.Last = now;
            s.LastAttack = now;
            s.Attacker = AttackerSkills(p);
            return s;
        }

        /// <summary>What a melee or missile attacker is holding: both weapons when dual wielding, the launcher and its ammo for missile.</summary>
        private static string WeaponLoadout(Player p, WorldObject weapon, WorldObject ammo)
        {
            if (ammo != null)
                return $"w{weapon?.Guid.Full ?? 0}:{ammo.WeenieClassId}";

            var main = p.GetEquippedMeleeWeapon(true);
            var off = p.GetDualWieldWeapon();
            if (off != null && (weapon == null || weapon == main || weapon == off))
                return $"w{main?.Guid.Full ?? 0}+{off.Guid.Full}";

            return $"w{weapon?.Guid.Full ?? 0}";
        }

        private static string AttackerSkills(Player p)
        {
            var parts = new List<string>();
            var weaponSkill = p.GetCurrentWeaponSkill();
            if (weaponSkill != Skill.None)
                parts.Add($"{weaponSkill} {p.GetCreatureSkill(weaponSkill).Current}");
            foreach (var sk in new[] { Skill.WarMagic, Skill.VoidMagic })
            {
                var cs = p.GetCreatureSkill(sk, false);
                if (cs != null && cs.AdvancementClass >= SkillAdvancementClass.Trained)
                    parts.Add($"{sk} {cs.Current}");
            }
            return string.Join(", ", parts);
        }

        private static SourceStats Src(DummySession s, string key)
        {
            if (!s.Sources.TryGetValue(key, out var st))
                s.Sources[key] = st = new SourceStats();
            return st;
        }

        private static void AddHit(DummySession s, SourceStats st, uint amount, bool crit)
        {
            s.Hits++; st.Hits++;
            s.Damage += amount; st.Damage += amount;
            st.Min = Math.Min(st.Min, amount); st.Max = Math.Max(st.Max, amount);
            if (crit) { s.Crits++; st.Crits++; }
        }

        /// <summary>A melee or missile attack (hit or evaded).</summary>
        public void RecordAttack(Player p, DamageEvent de, WorldObject damageSource)
        {
            if (p == null || de == null || de.GeneralFailure)
                return;

            lock (sessionLock)
            {
                var weapon = de.Weapon;
                var ammo = damageSource != null && damageSource != weapon && damageSource != p ? damageSource : null;
                var s = SessionFor(p, WeaponLoadout(p, weapon, ammo));
                if (s == null)
                    return;
                var st = Src(s, $"w{weapon?.Guid.Full ?? 0}:{ammo?.WeenieClassId ?? 0}");

                if (st.Info == null)
                {
                    st.Label = (weapon?.Name ?? "Unarmed") + (ammo != null ? $" + {ammo.Name}" : "");
                    st.Info = new Dictionary<string, object> { ["kind"] = weapon == null ? "unarmed" : ammo != null ? "missile" : "melee" };
                    AddItemStats(st.Info, "", weapon);
                    AddItemStats(st.Info, "ammo_", ammo);
                    AddSkill(st.Info, p, weapon?.WeaponSkill ?? p.GetCurrentWeaponSkill());
                    st.Info["combat_mode"] = p.CombatMode.ToString();
                }

                s.Attacks++; st.Attacks++;

                if (de.Evaded)
                {
                    s.Evaded++; st.Misses++;
                }
                else if (de.HasDamage)
                {
                    AddHit(s, st, (uint)Math.Round(de.Damage), de.IsCritical);
                    var dt = de.DamageType.ToString();
                    st.DamageTypes[dt] = st.DamageTypes.TryGetValue(dt, out var n) ? n + 1 : 1;
                }
            }

            SetMaxVitals();
        }

        /// <summary>A war, void or life projectile (hit or resisted).</summary>
        public void RecordSpell(Player p, Spell spell, uint amount, bool crit, bool resisted, WorldObject launcher = null)
        {
            if (p == null || spell == null)
                return;

            lock (sessionLock)
            {
                var s = SessionFor(p, $"s{spell.Id}:{launcher?.Guid.Full ?? 0}", p.CombatMode != CombatMode.Magic);
                if (s == null)
                    return;
                var st = Src(s, $"s{spell.Id}:{launcher?.Guid.Full ?? 0}");

                if (st.Info == null)
                {
                    st.Label = spell.Name + (launcher != null && launcher != p ? $" ({launcher.Name})" : "");
                    st.Info = new Dictionary<string, object>
                    {
                        ["kind"] = spell.School.ToString(),
                        ["spell"] = spell.Name,
                        ["spell_id"] = spell.Id,
                        ["spell_level"] = spell.Level,
                        ["spell_shape"] = SpellProjectile.GetProjectileSpellType(spell.Id).ToString(),
                        ["damage_type"] = spell.DamageType.ToString(),
                    };
                    if (launcher != null && launcher != p)
                        AddItemStats(st.Info, "caster_", launcher);
                    AddSkill(st.Info, p, spell.School switch
                    {
                        MagicSchool.WarMagic => Skill.WarMagic,
                        MagicSchool.VoidMagic => Skill.VoidMagic,
                        MagicSchool.LifeMagic => Skill.LifeMagic,
                        MagicSchool.CreatureEnchantment => Skill.CreatureEnchantment,
                        _ => Skill.None
                    });
                }

                s.Attacks++; st.Attacks++;

                if (resisted) { s.Resisted++; st.Misses++; }
                else AddHit(s, st, amount, crit);
            }

            SetMaxVitals();
        }

        /// <summary>A damage-over-time tick (counted as damage, not as an attack).</summary>
        public void RecordDot(Player p, DamageType damageType, float amount)
        {
            if (p == null)
                return;

            lock (sessionLock)
            {
                if (!sessions.TryGetValue(p.Guid.Full, out var s))
                    return; // only while that player is attacking

                // ticks still landing after the attacker stopped are left out: they would add damage without adding time.
                // A tick never keeps a session open or counts as time, only attacks do
                if ((DateTime.UtcNow - s.LastAttack).TotalSeconds > DotGraceSeconds(s))
                    return;
                var st = Src(s, $"dot:{damageType}");
                if (st.Info == null)
                {
                    st.Label = $"DoT ({damageType})";
                    st.Info = new Dictionary<string, object> { ["kind"] = "dot", ["damage_type"] = damageType.ToString() };
                    if (damageType == DamageType.Nether)
                        AddSkill(st.Info, p, Skill.VoidMagic);
                }
                var a = (uint)Math.Round(amount);
                st.Hits++; st.Damage += a; s.Damage += a;
                st.Min = Math.Min(st.Min, a); st.Max = Math.Max(st.Max, a);
            }

            SetMaxVitals();
        }

        public bool ResetSession(uint characterId)
        {
            lock (sessionLock)
                return sessions.Remove(characterId);
        }

        /// <summary>Closes that character's session now and saves it, the same as the 15 second timeout would (/dummy next).</summary>
        public bool FinishSession(uint characterId)
        {
            DummySession s;
            lock (sessionLock)
            {
                if (!sessions.TryGetValue(characterId, out s))
                    return false;
                sessions.Remove(characterId);
            }
            Finish(s);
            return s.Attacks > 0 || s.Damage > 0;
        }

        // ---------------------------------------------------------------- reports

        public override void Heartbeat(double currentUnixTime)
        {
            base.Heartbeat(currentUnixTime);

            EnsureSetupLoaded();

            RefreshBuffs();

            if (Health.Current < Health.MaxValue)
                SetMaxVitals();

            var now = DateTime.UtcNow;
            var finished = new List<DummySession>();
            var interim = new List<(DummySession s, string line)>();

            lock (sessionLock)
            {
                foreach (var s in sessions.Values.ToList())
                {
                    if ((now - s.LastAttack).TotalSeconds >= 15)
                    {
                        finished.Add(s);
                        sessions.Remove(s.CharacterId);
                    }
                    else if ((now - s.LastReport).TotalSeconds >= 10 && s.Hits > s.HitsAtLastReport)
                    {
                        s.LastReport = now;
                        s.HitsAtLastReport = s.Hits;
                        interim.Add((s, $"[{Name}] {Seconds(s):0}s: {s.Damage:N0} damage, {Dps(s):N1} DPS, {s.Hits} hits, crits {Pct(s.Crits, s.Hits)}, evaded {Pct(s.Evaded, s.Attacks)}, resisted {Pct(s.Resisted, s.Attacks)}"));
                    }
                }
            }

            foreach (var (s, line) in interim)
                PlayerManager.GetOnlinePlayer(s.CharacterId)?.Session?.Network.EnqueueSend(new GameMessageSystemChat(line, ChatMessageType.Broadcast));

            foreach (var s in finished)
                Finish(s);
        }

        /// <summary>The time a session's damage is spread over. Attacks are counted from the first to the last, which is one
        /// attack interval short of the time they really took (5 swings span 4 gaps), so that interval is added back. Without
        /// it a short session reads too high, and a slow weapon more so than a fast one.</summary>
        private static double Seconds(DummySession s)
        {
            var span = (s.LastAttack - s.Start).TotalSeconds;
            if (s.Attacks >= 2 && span > 0)
                span *= s.Attacks / (double)(s.Attacks - 1);
            return Math.Max(1.0, span);
        }

        /// <summary>How long after the last attack a damage-over-time tick still counts: a little over one attack interval.</summary>
        private static double DotGraceSeconds(DummySession s)
        {
            var span = (s.LastAttack - s.Start).TotalSeconds;
            var interval = s.Attacks >= 2 ? span / (s.Attacks - 1) : 0;
            return Math.Max(5.0, interval * 1.5);
        }
        private static double Dps(DummySession s) => s.Damage / Seconds(s);
        private static string Pct(int n, int of) => of == 0 ? "0%" : $"{100.0 * n / of:0.#}%";

        private string SourceLines(DummySession s) => string.Join("\n", s.Sources.OrderByDescending(kv => kv.Value.Damage).Select(kv =>
        {
            var st = kv.Value;
            var avg = st.Hits > 0 ? st.Damage / (double)st.Hits : 0;
            return $"  {st.Label ?? kv.Key}: {st.Damage:N0} damage, {st.Hits} hits" +
                   (st.Hits > 0 ? $", avg {avg:N1} (min {st.Min:N0}, max {st.Max:N0})" : "") +
                   (st.Crits > 0 ? $", {st.Crits} crits" : "") +
                   (st.Misses > 0 ? $", {st.Misses} evaded/resisted" : "");
        }));

        private void Finish(DummySession s)
        {
            if (s.Attacks == 0 && s.Damage == 0)
                return;

            var sources = SourceLines(s);
            var report = $"[{Name}] Final: {s.Damage:N0} damage in {Seconds(s):0.0}s = {Dps(s):N1} DPS. {s.Attacks} attacks, {s.Hits} hits, " +
                         $"crits {Pct(s.Crits, s.Hits)}, evaded {Pct(s.Evaded, s.Attacks)}, resisted {Pct(s.Resisted, s.Attacks)}.\n{sources}";

            PlayerManager.GetOnlinePlayer(s.CharacterId)?.Session?.Network.EnqueueSend(new GameMessageSystemChat(report, ChatMessageType.Broadcast));

            var setup = $"{DescribeSetup()}; attacker: {s.Attacker}";
            var sourcesJson = JsonSerializer.Serialize(s.Sources.Values.OrderByDescending(v => v.Damage).Select(v =>
            {
                var row = new Dictionary<string, object>(v.Info ?? new Dictionary<string, object>())
                {
                    ["label"] = v.Label,
                    ["attacks"] = v.Attacks,
                    ["hits"] = v.Hits,
                    ["misses"] = v.Misses,
                    ["crits"] = v.Crits,
                    ["damage_total"] = v.Damage,
                    ["min"] = v.Hits > 0 ? v.Min : 0,
                    ["max"] = v.Max,
                    ["avg"] = v.Hits > 0 ? Math.Round(v.Damage / (double)v.Hits, 2) : 0,
                    ["damage_types"] = v.DamageTypes,
                };
                return row;
            }).ToList());
            var settings = JsonSerializer.Serialize(PvpSettingsSnapshot());
            var guid = Guid.Full;
            var (start, end, secs, dps) = (s.Start, s.Last, Seconds(s), Dps(s));

            DatabaseManager.Shard.MarketEnqueue(() => DatabaseManager.Shard.BaseDatabase.PvpToolsExecute(
                @"INSERT INTO training_dummy_session (started_At, ended_At, dummy_Guid, character_Id, character_Name, character_Level, seconds, attacks, hits, evaded, resisted, crits, damage, dps, dummy_Setup, sources, settings, sources_json)
                  VALUES (@s, @e, @g, @ci, @cn, @cl, @sec, @a, @h, @ev, @r, @c, @d, @dps, @setup, @src, @set, @sj);",
                ("@s", start), ("@e", end), ("@g", guid), ("@ci", s.CharacterId), ("@cn", s.Name), ("@cl", s.Level), ("@sec", secs),
                ("@a", s.Attacks), ("@h", s.Hits), ("@ev", s.Evaded), ("@r", s.Resisted), ("@c", s.Crits), ("@d", s.Damage), ("@dps", dps),
                ("@setup", setup.Length > 1024 ? setup.Substring(0, 1024) : setup), ("@src", sources), ("@set", settings), ("@sj", sourcesJson)));
        }

        /// <summary>Every PvP setting in effect right now (doubles, longs and bools whose name has "pvp").</summary>
        public static SortedDictionary<string, object> PvpSettingsSnapshot()
        {
            var d = new SortedDictionary<string, object>();
            foreach (var k in DefaultPropertyManager.DefaultDoubleProperties.Keys.Where(k => k.Contains("pvp")))
                d[k] = PropertyManager.GetDouble(k).Item;
            foreach (var k in DefaultPropertyManager.DefaultLongProperties.Keys.Where(k => k.Contains("pvp")))
                d[k] = PropertyManager.GetLong(k).Item;
            foreach (var k in DefaultPropertyManager.DefaultBooleanProperties.Keys.Where(k => k.Contains("pvp")))
                d[k] = PropertyManager.GetBool(k).Item;
            return d;
        }
    }
}
