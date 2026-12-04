using System;

using ACE.Common;
using ACE.Database;
using ACE.Entity.Enum;
using ACE.Entity.Enum.Properties;
using ACE.Server.Factories.Entity;
using ACE.Server.Factories.Enum;
using ACE.Server.Managers;

namespace ACE.Server.Factories
{
    /// <summary>
    /// JawnTide: the Skeletal Rynshay armor pieces in random loot.
    /// A platemail-class drop that covers one slot can be swapped for the Skeletal Rynshay piece of that slot.
    /// The piece is a copy of the platemail piece with another look, and it is rolled as platemail from there on
    /// </summary>
    public static class SkeletalRynshayLoot
    {
        /// <summary>
        /// The first piece: 73370200 + colour * 10 + slot
        /// </summary>
        public const uint FirstWcid = 73370200;

        public const int Colours = 5;

        // in the order of the pieces: helm, breastplate, girth, pauldrons, bracers, gauntlets, tassets, greaves, sollerets
        private static readonly EquipMask[] Slots =
        {
            EquipMask.HeadWear, EquipMask.ChestArmor, EquipMask.AbdomenArmor, EquipMask.UpperArmArmor, EquipMask.LowerArmArmor,
            EquipMask.HandWear, EquipMask.UpperLegArmor, EquipMask.LowerLegArmor, EquipMask.FootWear
        };

        public static void TrySwap(TreasureRoll roll)
        {
            var chance = PropertyManager.GetDouble("skeletal_rynshay_loot_chance").Item;

            if (chance <= 0.0)
                return;

            switch (roll.ArmorType)
            {
                case TreasureArmorType.Platemail:
                case TreasureArmorType.Scalemail:
                case TreasureArmorType.Yoroi:
                case TreasureArmorType.Diforsa:
                    break;

                default:
                    return;
            }

            var weenie = DatabaseManager.World.GetCachedWeenie((uint)roll.Wcid);

            if (weenie == null || weenie.PropertiesInt == null || !weenie.PropertiesInt.TryGetValue(PropertyInt.ValidLocations, out var locations))
                return;

            var slot = Array.IndexOf(Slots, (EquipMask)locations);

            if (slot < 0)
                return;     // a shield, or a piece that covers more than one slot

            if (ThreadSafeRandom.Next(0.0f, 1.0f) >= chance)
                return;

            var wcid = FirstWcid + (uint)ThreadSafeRandom.Next(0, Colours - 1) * 10 + (uint)slot;

            // not there (content not imported): leave the drop as it was
            if (DatabaseManager.World.GetCachedWeenie(wcid) == null)
                return;

            roll.Wcid = (ACE.Server.Factories.Enum.WeenieClassName)wcid;
            roll.ArmorType = TreasureArmorType.Platemail;
        }
    }
}
