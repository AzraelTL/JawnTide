using System.Collections.Generic;

using ACE.Common;
using ACE.Server.WorldObjects;

namespace ACE.Server.Entity.Mutations
{
    public class Mutation
    {
        public List<float> Chances = new List<float>();

        public List<MutationOutcome> Outcomes = new List<MutationOutcome>();

        /// <param name="rolls">JawnTide: the outcome is rolled this many times and the highest roll is kept. The scripts
        /// list their outcomes from worst to best, so 2 or more pushes the result toward the top of the tier's range</param>
        public bool TryMutate(WorldObject wo, int tier, double rng, int rolls = 1)
        {
            // if at least 6 tiers are defined,
            // if we are rolling for a higher tier,
            // fall back on highest tier?
            if (Chances.Count >= 6 && tier > Chances.Count)
                tier = Chances.Count;

            if (tier < 1 || tier > Chances.Count)
                return false;

            // does it pass the roll to mutate for the tier?
            if (rng >= Chances[tier - 1])
                return false;

            // roll again to select the mutations
            rng = ThreadSafeRandom.Next(0.0f, 1.0f);
            for (var i = 1; i < rolls; i++)
                rng = System.Math.Max(rng, ThreadSafeRandom.Next(0.0f, 1.0f));

            var mutated = false;
            foreach (var outcome in Outcomes)
                mutated |= outcome.TryMutate(wo, rng);

            return mutated;
        }
    }
}
