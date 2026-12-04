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
    /// JawnTide: Skeletal Rynshay armor in random loot, as an armor type of its own.
    /// When loot rolls a piece of armor, there is a chance it is a Skeletal Rynshay piece (any of the nine slots, any colour).
    /// No other armor type is singled out to make room for it. Its stats are rolled the way platemail's are
    /// </summary>
    public static class SkeletalRynshayLoot
    {
        /// <summary>
        /// The first piece: 73370200 + colour * 10 + slot
        /// </summary>
        public const uint FirstWcid = 73370200;

        public const int Colours = 5;

        /// <summary>
        /// Helm, breastplate, girth, pauldrons, bracers, gauntlets, tassets, greaves, sollerets
        /// </summary>
        public const int Slots = 9;

        public static bool TryRoll(TreasureDeath treasureDeath, TreasureRoll roll)
        {
            var chance = PropertyManager.GetDouble("skeletal_rynshay_loot_chance").Item;

            if (chance <= 0.0 || treasureDeath.Tier < PropertyManager.GetLong("skeletal_rynshay_loot_min_tier").Item)
                return false;

            if (ThreadSafeRandom.Next(0.0f, 1.0f) >= chance)
                return false;

            var wcid = FirstWcid + (uint)ThreadSafeRandom.Next(0, Colours - 1) * 10 + (uint)ThreadSafeRandom.Next(0, Slots - 1);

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
