using log4net;

using ACE.Database.Models.World;
using ACE.Server.Factories.Entity;
using ACE.Server.WorldObjects;
using ACE.Server.Managers;
using System;

namespace ACE.Server.Factories.Tables
{
    public static class GearRatingChance
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);


        private static ChanceTable<bool> RatingChance = new ChanceTable<bool>()
        {
            ( false, 0.75f ),
            ( true,  0.25f ),
        };

        private static ChanceTable<int> ArmorRating = new ChanceTable<int>()
        {
            ( 1, 0.95f ),
            ( 2, 0.05f ),
        };

        private static ChanceTable<int> T9_ArmorRating = new ChanceTable<int>()
        {
            ( 1, 0.4f ),
            ( 2, 0.6f ),
        };

        private static ChanceTable<int> ClothingJewelryRating = new ChanceTable<int>()
        {
            ( 1, 0.70f ),
            ( 2, 0.25f ),
            ( 3, 0.05f ),
        };

        private static ChanceTable<int> T9_ClothingJewelryRating = new ChanceTable<int>()
        {
            ( 1, 0.5f ),
            ( 2, 0.4f ),
            ( 3, 0.1f ),
        };

        public static int Roll(WorldObject wo, TreasureDeath profile, TreasureRoll roll)
        {
            if (profile.DisableRatings)
            {
                return 0;
            }

            // JawnTide: a loot profile can have its own armor rating chance and its own share of 2s (loot_armor_odds)
            if (profile.Tier < 9 && roll.HasArmorLevel(wo) && !wo.IsShield)
            {
                if (LootStageRates.Jackpot)
                    return 2;

                var armorOdds = LootStageRates.GetArmorOdds(profile);
                var bonusChance = armorOdds.Rating;
                var bonusTwos = armorOdds.Twos;

                if (bonusChance >= 0.0 || bonusTwos >= 0.0)
                {
                    var rated = bonusChance >= 0.0
                        ? ACE.Common.ThreadSafeRandom.Next(0.0f, 1.0f) < bonusChance
                        : ACE.Common.ThreadSafeRandom.Next(0.0f, 1.0f) < Math.Clamp(PropertyManager.GetDouble("rating_drop_rate").Item, 0.0, 1.0);

                    if (!rated)
                        return 0;

                    if (bonusTwos >= 0.0)
                        return ACE.Common.ThreadSafeRandom.Next(0.0f, 1.0f) < bonusTwos ? 2 : 1;

                    return ArmorRating.Roll(LootStageRates.TopQuality(profile));
                }
            }

            var rating_drop_rate = (float)Math.Max(0.0f, PropertyManager.GetDouble("rating_drop_rate").Item);
            if (rating_drop_rate > 1.0f)
            {
                rating_drop_rate = 1.0f;
            }

            if (rating_drop_rate < 0.0f)
            {
                rating_drop_rate = 0.0f;
            }

            RatingChance = new ChanceTable<bool>()
            {
                ( false, 1.0f - rating_drop_rate ),
                ( true,  rating_drop_rate ),
            };

            // initial roll for rating chance
            if (!RatingChance.Roll(LootStageRates.TopQuality(profile)))
                return 0;

            // roll for the actual rating
            ChanceTable<int> rating = null;

            if (roll.HasArmorLevel(wo))
            {
                if (profile.Tier >= 9)
                {
                    rating = T9_ArmorRating;
                }
                else
                {
                    rating = ArmorRating;
                }
            }
            else if (roll.IsClothing || roll.IsJewelry || roll.IsCloak)
            {
                if (profile.Tier >= 9)
                {
                    rating = T9_ClothingJewelryRating;
                }
                else
                {
                    rating = ClothingJewelryRating;
                }
            }
            else
            {
                log.Error($"GearRatingChance.Roll({wo.Name}, {profile.TreasureType}, {roll.ItemType}): unknown item type");
                return 0;
            }

            return rating.Roll(LootStageRates.TopQuality(profile));
        }
    }
}
