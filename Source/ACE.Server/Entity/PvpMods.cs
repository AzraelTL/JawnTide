using System;
using ACE.Entity.Enum;
using ACE.Server.Managers;
using ACE.Server.WorldObjects;

namespace ACE.Server.Entity
{
    /// <summary>
    /// JawnTide: the PvP damage settings, with their arena versions. Inside an arena (any arena match) each pvp_ setting is
    /// read from arena_pvp_... instead, unless that is below 0 (the default -1), which means "same as outside".
    /// arena_1v1_global_dmg_mod still applies on top in 1v1 matches.
    /// </summary>
    public static class PvpMods
    {
        /// <summary>True when the one being hit stands in an arena match (the arena rules decide by the defender's location).</summary>
        public static bool InArena(WorldObject defender) => defender?.Location != null && ArenaLocation.IsArenaLocation(defender.Location);

        public static double Get(string key, bool arena, double fallback = 0.0)
        {
            if (arena)
            {
                var a = PropertyManager.GetDouble("arena_" + key, -1.0).Item;
                if (a >= 0)
                    return a;
            }
            return PropertyManager.GetDouble(key, fallback).Item;
        }

        /// <summary>
        /// A weapon class setting: pvp_dmg_mod_{cls}{suffix}, cls = fw, lw or hw (suffix "" or "_ar", "_cb", "_cb_crit", "_cs",
        /// "_hollow", "_phantom"). Unarmed Combat weapons (cestus, katar, nekode and the like) are tuned apart from the rest of
        /// their class: for them pvp_dmg_mod_{cls}_ua{suffix} is used in its place whenever it is 0 or more. -1 (the default)
        /// means "same as the class". In an arena: arena UA value, else the outside UA value, else the class value.
        /// </summary>
        public static double Class(WorldObject weapon, string cls, string suffix, bool arena)
        {
            if (weapon != null && weapon.W_WeaponType == WeaponType.Unarmed)
            {
                var ua = Get("pvp_dmg_mod_" + cls + "_ua" + suffix, arena, -1.0);
                if (ua >= 0)
                    return ua;
            }
            return Get("pvp_dmg_mod_" + cls + suffix, arena);
        }

        /// <summary>
        /// The weapon type a crit chance setting is named for: "hw", "lw", "fw", "2h", "bow", "xbow" or "tw", by the same
        /// rules as the damage settings (DamageEvent); "" for anything else (a wand's type is its spell's: "war" or "void").
        /// </summary>
        public static string WeaponKind(WorldObject weapon)
        {
            if (weapon == null)
                return "";
            switch (weapon.WeaponSkill)
            {
                case Skill.HeavyWeapons: return "hw";
                case Skill.LightWeapons: return "lw";
                case Skill.FinesseWeapons: return "fw";
                case Skill.TwoHandedCombat: return "2h";
                case Skill.MissileWeapons:
                    if (weapon.DefaultCombatStyle == CombatStyle.Bow) return "bow";
                    if (weapon.DefaultCombatStyle == CombatStyle.Crossbow) return "xbow";
                    if (weapon.IsThrownWeapon || weapon.IsAtlatl) return "tw";
                    return "";
                default: return "";
            }
        }

        /// <summary>
        /// What a Critical Strike (<paramref name="criticalStrike"/>) or Crippling Blow weapon's crit chance is multiplied by
        /// against a player: the setting for every weapon type (pvp_cs_critrate_mod / pvp_cb_critrate_mod) times the one for
        /// this type (pvp_critrate_mod_{kind}_cs / _cb; none for a kind of ""). Never below 0.
        /// </summary>
        public static float CritRateMod(string kind, bool criticalStrike, bool arena)
        {
            var mod = Get(criticalStrike ? "pvp_cs_critrate_mod" : "pvp_cb_critrate_mod", arena, 1.0);
            if (!string.IsNullOrEmpty(kind))
                mod *= Get("pvp_critrate_mod_" + kind + (criticalStrike ? "_cs" : "_cb"), arena, 1.0);
            return (float)Math.Max(0.0, mod);
        }

        public static long DamageCap(bool arena)
        {
            if (arena)
            {
                var a = PropertyManager.GetLong("arena_pvp_damage_cap", -1).Item;
                if (a >= 0)
                    return a;
            }
            return PropertyManager.GetLong("pvp_damage_cap").Item;
        }
    }
}
