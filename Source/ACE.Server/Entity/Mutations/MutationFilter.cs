using System.Collections.Generic;

using ACE.Common;
using ACE.Server.WorldObjects;

namespace ACE.Server.Entity.Mutations
{
    public class MutationFilter
    {
        public List<Mutation> Mutations = new List<Mutation>();

        // MutationFilter -> Mutation -> MutationOutcome -> EffectList -> Effect
        
        /// <param name="rolls">JawnTide: roll this many times and keep the highest. The weapon scripts list their outcomes from
        /// worst to best, so 2 or more pushes weapons toward the top of their tier's stat ranges (loot_weapon_stat_rolls)</param>
        public bool TryMutate(WorldObject wo, int tier = 1, int rolls = 1)
        {
            // one roll decides which mutations apply for the tier, as in stock. The extra rolls belong to the choice
            // of outcome inside each mutation (they were applied to this roll before, where they changed nothing)
            var rng = ThreadSafeRandom.Next(0.0f, 1.0f);

            var mutated = false;

            foreach (var mutation in Mutations)
                mutated |= mutation.TryMutate(wo, tier, rng, rolls);

            return mutated;
        }
    }
}
