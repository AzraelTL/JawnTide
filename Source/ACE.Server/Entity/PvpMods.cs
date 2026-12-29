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

        /// <summary>The base chance of a critical hit on a player (or a Target Drudge): pvp_crit_chance_base_physical / _magic, never below 0.</summary>
        public static float CritChanceBase(bool magic, bool arena) =>
            (float)Math.Max(0.0, Get(magic ? "pvp_crit_chance_base_magic" : "pvp_crit_chance_base_physical", arena, magic ? 0.05 : 0.1));

        /// <summary>What a Critical Strike weapon's crit chance is multiplied by against a player: pvp_cs_critrate_mod, never below 0.</summary>
        public static float CriticalStrikeRateMod(bool arena) => (float)Math.Max(0.0, Get("pvp_cs_critrate_mod", arena, 1.0));

        /// <summary>The finished chance of a critical hit on a player, held to pvp_crit_chance_max (0 to 1).</summary>
        public static float CapCritChance(float chance, bool arena) =>
            Math.Min(chance, (float)Math.Clamp(Get("pvp_crit_chance_max", arena, 1.0), 0.0, 1.0));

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
