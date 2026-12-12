using System;
using System.Collections.Generic;
using System.Diagnostics;

using ACE.Entity.Enum;
using ACE.Entity.Models;
using ACE.Server.Entity;
using ACE.Server.Physics.Animation;

namespace ACE.Server.WorldObjects
{
    /// <summary>
    /// JawnTide /weapontest: works out what a weapon does to a Target Drudge without anyone swinging it.
    ///
    /// The weapon is put in this character's hand on the server only (nothing is sent to any client), the real hit
    /// calculation (DamageEvent.CalculateDamage, the one a live swing or shot goes through) is run against the drudge as
    /// many times as asked, and the weapon is taken out again, all inside one game-thread action. No damage is applied
    /// and nothing is recorded on the drudge. The time an attack takes is worked out the way the attack code does it:
    /// the swing animation at this character's speed plus the power bar refill for melee, and aim, reload and the
    /// accuracy bar refill for missile.
    /// </summary>
    partial class Player
    {
        internal class WeaponTestTally
        {
            public int Attacks, Strikes, Hits, Evaded, Crits, Capped, Failed;
            public long Damage, CritDamage;
            public uint Min = uint.MaxValue, Max;
            public double Seconds;

            // the same for every attack with one weapon; taken from the last one
            public float EvadeChance, CritChance;
            public uint AttackSkill, DefenseSkill;
            public string Stance;
            public string Problem;

            public readonly Dictionary<string, int> DamageTypes = new Dictionary<string, int>();
            public readonly Dictionary<string, int> AttackTypes = new Dictionary<string, int>();

            // melee: time and strikes of each swing animation seen
            internal readonly Dictionary<MotionCommand, (float length, int strikes)> Swings = new Dictionary<MotionCommand, (float, int)>();
            internal MotionCommand PrevMotion;
            internal bool ItemSpellsOn;
        }

        /// <summary>
        /// Nothing in either hand: the test puts its own weapon there
        /// </summary>
        internal bool WeaponTestHandsFree => GetEquippedMainHand() == null && GetEquippedOffHand() == null;

        /// <summary>
        /// Runs up to 'attacks' attacks with the weapon against the drudge, stopping early when the time budget is used up.
        /// Returns how many were run; -1 when the weapon could not be used (tally.Problem says why).
        /// bar = the power bar for melee, the accuracy bar for missile (0 to 1). projectile = the ammo for a launcher.
        /// </summary>
        internal int WeaponTestRun(WorldObject weapon, WorldObject projectile, Creature target, float bar, AttackHeight height,
            WeaponTestTally tally, int attacks, double budgetMs)
        {
            if (weapon == null || target == null || attacks <= 0)
                return 0;

            if (!WeaponTestHandsFree)
            {
                tally.Problem = "something is in your hands";
                return -1;
            }

            var missile = weapon.IsRanged;

            if (missile && projectile == null)
            {
                tally.Problem = "no ammunition for it";
                return -1;
            }

            var slot = missile ? EquipMask.MissileWeapon
                : ((weapon.ValidLocations ?? EquipMask.None) & EquipMask.TwoHanded) != 0 ? EquipMask.TwoHanded : EquipMask.MeleeWeapon;

            var savedMode = CombatMode;
            var savedPower = _powerLevel;
            var savedAccuracy = _accuracyLevel;
            var savedHeight = AttackHeight;
            var savedType = AttackType;

            var onMe = new List<uint>();
            var equipped = false;
            var done = 0;

            try
            {
                if (!TryEquipObject(weapon, slot))
                {
                    tally.Problem = "it could not be wielded";
                    return -1;
                }
                equipped = true;

                CombatMode = missile ? CombatMode.Missile : CombatMode.Melee;

                // the weapon's own spells, as wielding it would cast them: on the weapon, or on its wielder for the aura kind
                foreach (var id in weapon.Biota.GetKnownSpellsIds(weapon.BiotaDatabaseLock))
                {
                    var spell = new Spell((uint)id);
                    if (spell.NotFound)
                        continue;

                    if (spell.School == MagicSchool.ItemEnchantment && !spell.HasItemCategory)
                    {
                        if (!tally.ItemSpellsOn)
                            weapon.EnchantmentManager.Add(spell, weapon, weapon, true);
                    }
                    else if (spell.School == MagicSchool.ItemEnchantment || spell.School == MagicSchool.CreatureEnchantment || spell.School == MagicSchool.LifeMagic)
                    {
                        EnchantmentManager.Add(spell, weapon, spell.School == MagicSchool.ItemEnchantment ? weapon : null, true);
                        onMe.Add(spell.Id);
                    }
                }
                tally.ItemSpellsOn = true;

                if (missile)
                    _accuracyLevel = bar;
                else
                    _powerLevel = bar;

                AttackHeight = height;

                var stance = GetCombatStance();
                tally.Stance = stance.ToString();

                var animSpeed = GetAnimSpeed();
                var cap = PvpMods.DamageCap(PvpMods.InArena(target));
                var timer = Stopwatch.StartNew();

                // missile: aim, reload, back to ready, then the accuracy bar refills (Player_Missile.LaunchMissile)
                var shotSeconds = 0.0;

                if (missile)
                {
                    shotSeconds = MotionTable.GetAnimationLength(MotionTableId, stance, MotionCommand.AimLevel)
                        + MotionTable.GetAnimationLength(MotionTableId, stance, MotionCommand.Reload, animSpeed)
                        + MotionTable.GetAnimationLength(MotionTableId, stance, MotionCommand.Reload, MotionCommand.Ready)
                        + AccuracyLevel;
                }

                while (done < attacks)
                {
                    var strikes = 1;
                    WorldObject source = weapon;

                    if (missile)
                    {
                        source = projectile;
                        tally.Seconds += shotSeconds;
                    }
                    else
                    {
                        // the swing: Player_Melee.GetSwingAnimation and Attack
                        AttackType = weapon.GetAttackType(stance, PowerLevel, false);

                        var motions = CombatTable.GetMotion(stance, height, AttackType, tally.PrevMotion);
                        if (motions == null || motions.Count == 0)
                        {
                            tally.Problem = $"no swing animation for {AttackType} in {stance}";
                            return done > 0 ? done : -1;
                        }

                        var subdivision = weapon.IsThrustSlash ? 0.66f : 0.33f;
                        var motion = motions.Count > 1 && PowerLevel < subdivision ? motions[1] : motions[0];
                        tally.PrevMotion = motion;

                        if (!tally.Swings.TryGetValue(motion, out var swing))
                        {
                            swing = (MotionTable.GetAnimationLength(MotionTableId, stance, motion, animSpeed),
                                MotionTable.GetAttackFrames(MotionTableId, stance, motion)?.Count ?? 0);
                            tally.Swings[motion] = swing;
                        }

                        if (swing.length <= 0 || swing.strikes <= 0)
                        {
                            tally.Problem = $"the {motion} swing has no length or no strike in {stance}";
                            return done > 0 ? done : -1;
                        }

                        strikes = swing.strikes;

                        // the swing, then the power bar refills
                        tally.Seconds += swing.length + PowerLevel;

                        var at = AttackType.ToString();
                        tally.AttackTypes[at] = tally.AttackTypes.TryGetValue(at, out var seen) ? seen + 1 : 1;
                    }

                    tally.Attacks++;
                    done++;

                    for (var i = 0; i < strikes; i++)
                    {
                        var de = DamageEvent.CalculateDamage(this, target, source);

                        tally.Strikes++;

                        if (de.GeneralFailure)
                        {
                            tally.Failed++;
                            continue;
                        }

                        tally.EvadeChance = de.EvasionChance;
                        tally.AttackSkill = de.EffectiveAttackSkill;
                        tally.DefenseSkill = de.EffectiveDefenseSkill;

                        if (de.Evaded)
                        {
                            tally.Evaded++;
                            continue;
                        }

                        if (!de.HasDamage)
                        {
                            tally.Failed++;
                            continue;
                        }

                        tally.CritChance = de.CriticalChance;

                        // the PvP damage cap, as on a live hit (Player_Combat.DamageTarget)
                        var damage = de.Damage;
                        if (damage > cap)
                        {
                            damage = cap;
                            tally.Capped++;
                        }

                        var amount = (uint)Math.Round(damage);

                        tally.Hits++;
                        tally.Damage += amount;
                        tally.Min = Math.Min(tally.Min, amount);
                        tally.Max = Math.Max(tally.Max, amount);

                        if (de.IsCritical)
                        {
                            tally.Crits++;
                            tally.CritDamage += amount;
                        }

                        var dt = de.DamageType.ToString();
                        tally.DamageTypes[dt] = tally.DamageTypes.TryGetValue(dt, out var n) ? n + 1 : 1;
                    }

                    if (timer.Elapsed.TotalMilliseconds >= budgetMs)
                        break;
                }

                return done;
            }
            finally
            {
                foreach (var id in onMe)
                    EnchantmentManager.RemoveUnseen(id, weapon.Guid.Full);

                if (equipped)
                    TryDequipObject(weapon.Guid, out _, out _);

                CombatMode = savedMode;
                _powerLevel = savedPower;
                _accuracyLevel = savedAccuracy;
                AttackHeight = savedHeight;
                AttackType = savedType;
            }
        }
    }
}
