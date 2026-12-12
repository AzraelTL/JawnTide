using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Text.Json;
using System.Threading.Tasks;

using ACE.Database;
using ACE.Entity.Enum;
using ACE.Entity.Models;
using ACE.Server.Entity.Actions;
using ACE.Server.Factories;
using ACE.Server.Managers;
using ACE.Server.Network;
using ACE.Server.WorldObjects;

using log4net;

namespace ACE.Server.Command.Handlers
{
    /// <summary>
    /// JawnTide: /weapontest runs every high end weapon against the nearest Target Drudge without anyone swinging.
    ///
    /// The set is what /maxweapons makes: every kind of heavy, light, finesse, two handed and missile weapon at its
    /// highest wield requirement, with Armor Rending, Critical Strike, Crippling Blow and with no imbue, plus the Deadly
    /// Hollow melee weapons and the Hollow launchers. Each is put in the tester's hand on the server only and the real hit
    /// calculation is run thousands of times against the drudge (see Player_WeaponTest); nothing is damaged and nothing
    /// lands in the drudge's own sessions. Melee is tested at a full power bar; every launcher at 20% and at 100% accuracy.
    ///
    /// Results go to weapon_test_run / weapon_test_result in the shard database, for the Weapon tests page of the LAN
    /// admin site. The work is spread over game ticks a few milliseconds at a time, so the server keeps running.
    /// </summary>
    public static class WeaponTestCommands
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        private const int DefaultAttacks = 5000;
        private const int MaxAttacks = 50000;

        /// <summary>milliseconds of work per step, and the pause between steps</summary>
        private const double StepBudgetMs = 6.0;
        private const double StepPauseSeconds = 0.05;

        private const double MaxDistance = 60.0;

        private static readonly uint[] HollowWeapons =
        {
            15447, // Deadly Hollow Axe
            15448, // Deadly Hollow Mace
            15449, // Deadly Hollow Spear
            15450, // Deadly Hollow Sword
            21360, // Deadly Hollow Katar
            21361, // Deadly Hollow Dagger
            21362, // Deadly Hollow Staff
            41712, // Deadly Hollow Two Handed Spear
            21960, // Hollow Atlatl
            21961, // Hollow Bow
            21962, // Hollow Crossbow
        };

        // ammunition: Deadly Prismatic for the loot launchers, Deadly Chorizite for the Hollow ones
        private const uint PrismaticArrow = 43951, PrismaticQuarrel = 43956, PrismaticDart = 43953;
        private const uint ChoriziteArrow = 21348, ChoriziteQuarrel = 21352, ChoriziteDart = 21350;

        private static readonly float[] MissileAccuracy = { 0.2f, 1.0f };

        private class Config
        {
            public MaxWeaponCommands.TestWeapon Item;
            public WorldObject Projectile;
            public float Bar;
            public readonly Player.WeaponTestTally Tally = new Player.WeaponTestTally();
            public bool Skipped;
        }

        private class Run
        {
            public long Key;
            public Session Session;
            public Player Player;
            public TrainingDummy Target;
            public int Attacks;
            public AttackHeight Height;
            public List<Config> Configs = new List<Config>();
            public List<WorldObject> Made = new List<WorldObject>();
            public int Index;
            public int NextNote;
            public Stopwatch Timer = Stopwatch.StartNew();
            public DateTime Started = DateTime.UtcNow;
            public string TargetSetup, TargetPosition, Attacker, Settings;
        }

        [CommandHandler("weapontest", AccessLevel.Admin, CommandHandlerFlag.RequiresWorld, 0,
            "Runs every high end weapon against the nearest Target Drudge without swinging: the real hit calculation, thousands of times per weapon. Results are on the Weapon tests page of the admin site.",
            "[attacks per weapon, default 5000] [high|medium|low]\n" +
            "Stand in front of a Target Drudge with nothing in your hands, buffed the way you want the attacker to be.\n" +
            "Tests what /maxweapons makes (every kind at its highest wield requirement: AR, CS, CB and no imbue) plus the Hollow weapons.\n" +
            "Melee is tested at full power; every launcher at 20% and at 100% accuracy. No damage is done and the drudge's own sessions are untouched.")]
        public static void HandleWeaponTest(Session session, params string[] parameters)
        {
            var player = session.Player;

            var attacks = DefaultAttacks;
            var height = AttackHeight.Medium;

            foreach (var p in parameters)
            {
                if (int.TryParse(p, out var n))
                    attacks = Math.Clamp(n, 100, MaxAttacks);
                else if (Enum.TryParse<AttackHeight>(p, true, out var h) && Enum.IsDefined(typeof(AttackHeight), h))
                    height = h;
                else
                {
                    CommandHandlerHelper.WriteOutputInfo(session, "Usage: /weapontest [attacks per weapon, default 5000] [high|medium|low]");
                    return;
                }
            }

            if (!player.WeaponTestHandsFree)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Empty both hands first (weapon, shield, wand): the test puts each weapon in your hand itself.");
                return;
            }

            var target = NearestDrudge(player);
            if (target == null)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"There is no Target Drudge within {MaxDistance:0} meters. Stand in front of one and try again.");
                return;
            }

            if (!MaxWeaponCommands.TryBegin())
            {
                CommandHandlerHelper.WriteOutputInfo(session, "A weapon test or /maxweapons is still running. Try again when it has finished.");
                return;
            }

            var run = new Run { Key = DateTimeOffset.UtcNow.ToUnixTimeMilliseconds(), Session = session, Player = player, Target = target, Attacks = attacks, Height = height };

            // read on the game thread
            var behind = Math.Abs(target.GetAngle(player)) > 90.0f;
            run.TargetPosition = behind ? "behind it" : "in front of it";
            run.TargetSetup = target.DescribeSetup();
            run.Attacker = DescribeAttacker(player);
            run.Settings = JsonSerializer.Serialize(TrainingDummy.PvpSettingsSnapshot());

            CommandHandlerHelper.WriteOutputInfo(session, $"Weapon test: getting the weapons ready (a few seconds the first time after a restart). Target: {target.Name}, you are {run.TargetPosition}."
                + (behind ? " Sneak Attack always lands from behind: stand in front for normal numbers." : ""));

            Task.Run(() =>
            {
                try
                {
                    Build(run);
                }
                catch (Exception ex)
                {
                    log.Error($"[WEAPONTEST] failed getting the weapons ready: {ex}");
                    CommandHandlerHelper.WriteOutputInfo(session, $"Weapon test failed: {ex.GetType().Name}: {ex.Message}");
                    Cleanup(run);
                    return;
                }

                // everything else runs on the world thread, between landblock ticks, a little at a time.
                // (Not the player's own queue: that stops running when the player leaves, and the test must always end)
                var chain = new ActionChain();
                chain.AddAction(WorldManager.ActionQueue, () => Step(run));
                chain.EnqueueChain();
            });
        }

        private static TrainingDummy NearestDrudge(Player player)
        {
            TrainingDummy best = null;
            var bestDistance = MaxDistance;

            foreach (var dummy in TrainingDummy.Placed.Values)
            {
                if (dummy == null || dummy.IsDestroyed || dummy.CurrentLandblock == null || dummy.Location == null)
                    continue;
                if (dummy.Location.Variation != player.Location.Variation)
                    continue;

                var distance = player.Location.DistanceTo(dummy.Location);
                if (distance <= bestDistance)
                {
                    best = dummy;
                    bestDistance = distance;
                }
            }
            return best;
        }

        private static string DescribeAttacker(Player p)
        {
            var d = new SortedDictionary<string, object>
            {
                ["name"] = p.Name,
                ["level"] = p.Level ?? 0,
            };

            foreach (var skill in new[] { Skill.HeavyWeapons, Skill.LightWeapons, Skill.FinesseWeapons, Skill.TwoHandedCombat, Skill.MissileWeapons,
                                          Skill.Recklessness, Skill.SneakAttack, Skill.Deception, Skill.DualWield })
            {
                var cs = p.GetCreatureSkill(skill, false);
                if (cs != null && cs.AdvancementClass >= SkillAdvancementClass.Trained)
                    d[skill.ToString()] = $"{cs.Current} ({cs.AdvancementClass})";
            }

            d["Strength"] = p.Strength.Current;
            d["Endurance"] = p.Endurance.Current;
            d["Coordination"] = p.Coordination.Current;
            d["Quickness"] = p.Quickness.Current;
            d["damage_rating"] = p.GetDamageRating();
            d["crit_damage_rating"] = p.GetCritDamageRating();
            d["pk_damage_rating"] = p.GetPKDamageRating();

            var buffs = p.Biota.PropertiesEnchantmentRegistry?.Clone(p.BiotaDatabaseLock);
            if (buffs != null)
                d["buffs"] = string.Join(", ", buffs.Select(e => TrainingDummy.SpellName((uint)e.SpellId)).Distinct().OrderBy(n => n));

            return JsonSerializer.Serialize(d);
        }

        private static uint AmmoFor(WorldObject launcher, bool hollow)
        {
            var type = launcher.AmmoType ?? AmmoType.None;

            if ((type & (AmmoType.Bolt | AmmoType.BoltCrystal | AmmoType.BoltChorizite)) != 0)
                return hollow ? ChoriziteQuarrel : PrismaticQuarrel;
            if ((type & (AmmoType.Atlatl | AmmoType.AtlatlCrystal | AmmoType.AtlatlChorizite)) != 0)
                return hollow ? ChoriziteDart : PrismaticDart;

            return hollow ? ChoriziteArrow : PrismaticArrow;
        }

        private static string CategoryOf(WorldObject weapon)
        {
            switch (weapon.WeaponSkill)
            {
                case Skill.HeavyWeapons: return "heavy";
                case Skill.LightWeapons: return "light";
                case Skill.FinesseWeapons: return "finesse";
                case Skill.TwoHandedCombat: return "twohanded";
                case Skill.MissileWeapons: return "missile";
                default: return weapon.WeaponSkill.ToString().ToLowerInvariant();
            }
        }

        /// <summary>
        /// Background thread: makes the weapons and lines up what to run
        /// </summary>
        private static void Build(Run run)
        {
            var items = new List<MaxWeaponCommands.TestWeapon>();

            foreach (var category in MaxWeaponCommands.WeaponCategories)
                items.AddRange(MaxWeaponCommands.BuildTopSet(run.Session, category));

            foreach (var wcid in HollowWeapons)
            {
                var wo = WorldObjectFactory.CreateNewWorldObject(wcid);
                if (wo == null)
                    continue;

                items.Add(new MaxWeaponCommands.TestWeapon
                {
                    Category = CategoryOf(wo),
                    Kind = wo.Name,
                    Variant = "Hollow",
                    Wield = wo.WieldDifficulty ?? 0,
                    Weapon = wo,
                });
            }

            foreach (var item in items)
            {
                run.Made.Add(item.Weapon);

                if (!item.Weapon.IsRanged)
                {
                    run.Configs.Add(new Config { Item = item, Bar = 1.0f });
                    continue;
                }

                foreach (var accuracy in MissileAccuracy)
                {
                    var projectile = WorldObjectFactory.CreateNewWorldObject(AmmoFor(item.Weapon, item.Variant == "Hollow"));
                    if (projectile != null)
                    {
                        projectile.ProjectileSource = run.Player;
                        projectile.ProjectileLauncher = item.Weapon;
                        projectile.ProjectileAmmo = projectile;
                        run.Made.Add(projectile);
                    }
                    run.Configs.Add(new Config { Item = item, Projectile = projectile, Bar = accuracy });
                }
            }
        }

        /// <summary>
        /// World thread: a few milliseconds of the test, then the next step is queued
        /// </summary>
        private static void Step(Run run)
        {
            try
            {
                var player = run.Player;

                if (player.Session == null || player.CurrentLandblock == null || player.IsDestroyed)
                {
                    log.Info($"[WEAPONTEST] {player.Name} left; the weapon test was dropped.");
                    Cleanup(run);
                    return;
                }

                if (run.Target.IsDestroyed || run.Target.CurrentLandblock == null)
                {
                    CommandHandlerHelper.WriteOutputInfo(run.Session, "Weapon test stopped: the Target Drudge is gone. Nothing was saved.");
                    Cleanup(run);
                    return;
                }

                if (!player.WeaponTestHandsFree)
                {
                    CommandHandlerHelper.WriteOutputInfo(run.Session, "Weapon test stopped: something was put in your hands. Nothing was saved. Empty your hands and run it again.");
                    Cleanup(run);
                    return;
                }

                var timer = Stopwatch.StartNew();

                while (run.Index < run.Configs.Count && timer.Elapsed.TotalMilliseconds < StepBudgetMs)
                {
                    var config = run.Configs[run.Index];
                    var left = run.Attacks - config.Tally.Attacks;

                    var ran = left <= 0 ? 0 : player.WeaponTestRun(config.Item.Weapon, config.Projectile, run.Target, config.Bar, run.Height, config.Tally, left,
                        Math.Max(0.5, StepBudgetMs - timer.Elapsed.TotalMilliseconds));

                    if (ran < 0)
                        config.Skipped = true;

                    if (ran <= 0 || config.Tally.Attacks >= run.Attacks || config.Tally.Problem != null)
                        run.Index++;
                }

                if (run.Index < run.Configs.Count)
                {
                    var percent = 100 * run.Index / run.Configs.Count;
                    if (percent >= run.NextNote + 25)
                    {
                        run.NextNote = percent / 25 * 25;
                        CommandHandlerHelper.WriteOutputInfo(run.Session, $"Weapon test: {percent}% ({run.Index} of {run.Configs.Count}).");
                    }

                    var chain = new ActionChain();
                    chain.AddDelaySeconds(StepPauseSeconds);
                    chain.AddAction(WorldManager.ActionQueue, () => Step(run));
                    chain.EnqueueChain();
                    return;
                }

                Finish(run);
            }
            catch (Exception ex)
            {
                log.Error($"[WEAPONTEST] failed: {ex}");
                CommandHandlerHelper.WriteOutputInfo(run.Session, $"Weapon test failed: {ex.GetType().Name}: {ex.Message}");
                Cleanup(run);
            }
        }

        private static void Finish(Run run)
        {
            // what the weapons are, read before they are destroyed
            var rows = new List<(Config config, string info)>();

            foreach (var config in run.Configs)
            {
                var info = new Dictionary<string, object>();
                TrainingDummy.AddItemStats(info, "", config.Item.Weapon);
                if (config.Projectile != null)
                    TrainingDummy.AddItemStats(info, "ammo_", config.Projectile);

                var t = config.Tally;
                if (t.DamageTypes.Count > 0) info["damage_types"] = t.DamageTypes;
                if (t.AttackTypes.Count > 0) info["attack_types"] = t.AttackTypes;
                if (t.Stance != null) info["stance"] = t.Stance;
                if (t.Capped > 0) info["hits_at_damage_cap"] = t.Capped;
                if (t.Failed > 0) info["failed"] = t.Failed;
                if (t.Problem != null) info["problem"] = t.Problem;

                rows.Add((config, JsonSerializer.Serialize(info)));
            }

            var seconds = run.Timer.Elapsed.TotalSeconds;
            var tested = run.Configs.Count(c => !c.Skipped && c.Tally.Attacks > 0);
            var skipped = run.Configs.Count - tested;

            Cleanup(run);

            Task.Run(() =>
            {
                try
                {
                    Save(run, rows, seconds);

                    CommandHandlerHelper.WriteOutputInfo(run.Session, $"Weapon test done: {tested} rows, {run.Attacks:N0} attacks each, in {seconds:0} seconds"
                        + (skipped > 0 ? $" ({skipped} could not be tested, see the page)" : "") + ". Open the Weapon tests page on the admin site.");
                    log.Info($"[WEAPONTEST] {run.Player.Name} ran a weapon test: {tested} rows, {run.Attacks} attacks each, {seconds:0.0}s.");
                }
                catch (Exception ex)
                {
                    log.Error($"[WEAPONTEST] failed saving: {ex}");
                    CommandHandlerHelper.WriteOutputInfo(run.Session, $"Weapon test ran but could not be saved: {ex.GetType().Name}: {ex.Message}");
                }
            });
        }

        private static void Cleanup(Run run)
        {
            foreach (var wo in run.Made)
            {
                try { wo.Destroy(); } catch { }
            }
            run.Made.Clear();

            MaxWeaponCommands.End();
        }

        private static int tablesChecked;

        private static void EnsureTables()
        {
            if (System.Threading.Interlocked.Exchange(ref tablesChecked, 1) == 1)
                return;

            var db = DatabaseManager.Shard.BaseDatabase;

            db.PvpToolsExecute(@"CREATE TABLE IF NOT EXISTS `weapon_test_run` (
                `run_Key` BIGINT NOT NULL PRIMARY KEY,
                `started_At` DATETIME NOT NULL,
                `seconds` DOUBLE NOT NULL DEFAULT 0,
                `character_Name` VARCHAR(64) NOT NULL DEFAULT '',
                `attacks_Per_Weapon` INT NOT NULL DEFAULT 0,
                `attack_Height` VARCHAR(16) NOT NULL DEFAULT '',
                `target_Position` VARCHAR(32) NOT NULL DEFAULT '',
                `target_Setup` TEXT NULL,
                `attacker` MEDIUMTEXT NULL,
                `settings` MEDIUMTEXT NULL
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;");

            db.PvpToolsExecute(@"CREATE TABLE IF NOT EXISTS `weapon_test_result` (
                `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
                `run_Key` BIGINT NOT NULL,
                `category` VARCHAR(16) NOT NULL DEFAULT '',
                `kind` VARCHAR(64) NOT NULL DEFAULT '',
                `variant` VARCHAR(16) NOT NULL DEFAULT '',
                `weapon_Name` VARCHAR(128) NOT NULL DEFAULT '',
                `wield` INT NOT NULL DEFAULT 0,
                `bar` DOUBLE NOT NULL DEFAULT 0,
                `attacks` INT NOT NULL DEFAULT 0,
                `strikes` INT NOT NULL DEFAULT 0,
                `hits` INT NOT NULL DEFAULT 0,
                `evaded` INT NOT NULL DEFAULT 0,
                `crits` INT NOT NULL DEFAULT 0,
                `damage` BIGINT NOT NULL DEFAULT 0,
                `crit_Damage` BIGINT NOT NULL DEFAULT 0,
                `min_Hit` INT NOT NULL DEFAULT 0,
                `max_Hit` INT NOT NULL DEFAULT 0,
                `seconds` DOUBLE NOT NULL DEFAULT 0,
                `evade_Chance` DOUBLE NOT NULL DEFAULT 0,
                `crit_Chance` DOUBLE NOT NULL DEFAULT 0,
                `attack_Skill` INT NOT NULL DEFAULT 0,
                `defense_Skill` INT NOT NULL DEFAULT 0,
                `info` MEDIUMTEXT NULL,
                KEY `run` (`run_Key`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;");
        }

        private static void Save(Run run, List<(Config config, string info)> rows, double seconds)
        {
            EnsureTables();

            var db = DatabaseManager.Shard.BaseDatabase;

            db.PvpToolsExecute(@"INSERT INTO weapon_test_run (run_Key, started_At, seconds, character_Name, attacks_Per_Weapon, attack_Height, target_Position, target_Setup, attacker, settings)
                VALUES (@k, @t, @s, @n, @a, @h, @p, @setup, @att, @set);",
                ("@k", run.Key), ("@t", run.Started), ("@s", seconds), ("@n", run.Player.Name), ("@a", run.Attacks), ("@h", run.Height.ToString()),
                ("@p", run.TargetPosition), ("@setup", run.TargetSetup), ("@att", run.Attacker), ("@set", run.Settings));

            foreach (var (config, info) in rows)
            {
                var t = config.Tally;

                db.PvpToolsExecute(@"INSERT INTO weapon_test_result (run_Key, category, kind, variant, weapon_Name, wield, bar, attacks, strikes, hits, evaded, crits, damage, crit_Damage,
                        min_Hit, max_Hit, seconds, evade_Chance, crit_Chance, attack_Skill, defense_Skill, info)
                    VALUES (@k, @cat, @kind, @var, @name, @wield, @bar, @attacks, @strikes, @hits, @evaded, @crits, @damage, @critdamage,
                        @min, @max, @seconds, @evade, @crit, @ask, @dsk, @info);",
                    ("@k", run.Key), ("@cat", config.Item.Category), ("@kind", config.Item.Kind), ("@var", config.Item.Variant),
                    ("@name", Trim(config.Item.Weapon.Name, 128)), ("@wield", config.Item.Wield), ("@bar", (double)config.Bar),
                    ("@attacks", t.Attacks), ("@strikes", t.Strikes), ("@hits", t.Hits), ("@evaded", t.Evaded), ("@crits", t.Crits),
                    ("@damage", t.Damage), ("@critdamage", t.CritDamage), ("@min", t.Hits > 0 ? (int)t.Min : 0), ("@max", (int)t.Max),
                    ("@seconds", t.Seconds), ("@evade", (double)t.EvadeChance), ("@crit", (double)t.CritChance),
                    ("@ask", (int)t.AttackSkill), ("@dsk", (int)t.DefenseSkill), ("@info", info));
            }
        }

        private static string Trim(string text, int max) => text == null ? "" : text.Length <= max ? text : text.Substring(0, max);
    }
}
