using System;

using ACE.Common;
using ACE.Database;
using ACE.Database.Models.World;
using ACE.Server.Factories.Entity;
using ACE.Server.Factories.Enum;
using ACE.Server.Managers;

namespace ACE.Server.Factories
{
    /// <summary>
    /// JawnTide: Death Knight armor in random loot, as an armor type of its own (the same way as Skeletal Rynshay).
    /// When loot rolls a piece of armor, there is a chance it is a Death Knight piece: any of the nine slots, any of the
    /// seven colours. The head slot has three looks (skull, spiked helm, horned helm), one of which is picked, so a head
    /// piece is no more likely than any other slot. Its stats are rolled the way platemail's are
    /// </summary>
    public static class DeathKnightLoot
    {
        /// <summary>
        /// The first piece: 73370300 + colour * 20 + piece
        /// </summary>
        public const uint FirstWcid = 73370300;

        /// <summary>
        /// Black, green, white, red, bone, copper, teal
        /// </summary>
        public const int Colours = 7;

        /// <summary>
        /// Head, breastplate, girth, pauldrons, bracers, gauntlets, tassets, greaves, sollerets
        /// </summary>
        public const int Slots = 9;

        /// <summary>
        /// The head pieces: 0 skull, 9 spiked helm, 10 horned helm
        /// </summary>
        private static readonly uint[] Heads = { 0, 9, 10 };

        public static bool TryRoll(TreasureDeath treasureDeath, TreasureRoll roll)
        {
            var chance = PropertyManager.GetDouble("death_knight_loot_chance").Item;

            if (chance <= 0.0 || treasureDeath.Tier < PropertyManager.GetLong("death_knight_loot_min_tier").Item)
                return false;

            if (ThreadSafeRandom.Next(0.0f, 1.0f) >= chance)
                return false;

            var piece = (uint)ThreadSafeRandom.Next(0, Slots - 1);

            if (piece == 0)
                piece = Heads[ThreadSafeRandom.Next(0, Heads.Length - 1)];

            var wcid = FirstWcid + (uint)ThreadSafeRandom.Next(0, Colours - 1) * 20 + piece;

            // not there (content not imported): roll armor as usual
            if (DatabaseManager.World.GetCachedWeenie(wcid) == null)
                return false;

            roll.Wcid = (ACE.Server.Factories.Enum.WeenieClassName)wcid;

            // the stats are rolled as platemail's are
            roll.ArmorType = TreasureArmorType.Platemail;

            return true;
        }
    }
}
