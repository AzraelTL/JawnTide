using System;
using System.Collections.Generic;
using System.Linq;

using ACE.Entity.Enum;
using ACE.Server.Entity;
using ACE.Server.Managers;
using ACE.Server.Network;

namespace ACE.Server.Command.Handlers
{
    public static class PkFarmCommands
    {
        // pkfarm list | check <name> | block <name> | unblock <name> | exempt <name> | unexempt <name>
        [CommandHandler("pkfarm", AccessLevel.Admin, CommandHandlerFlag.None, 1,
            "The PK farm guard: who gives no PK quest credit when killed.",
            "list | check <name> | block <name> | unblock <name> | exempt <name> | unexempt <name>\n"
            + "list: the characters that are farmed out right now (they have died to PK kills too often), and the ones blocked or exempted by hand.\n"
            + "check: one character's recent PK deaths and whether killing it gives credit.\n"
            + "block / unblock: a blocked character never gives PK quest credit.\n"
            + "exempt / unexempt: an exempt character is never treated as farmed out.\n"
            + "The limits are the pk_farm_* settings; pk_farm_guard turns the whole thing on or off.")]
        public static void HandlePkFarm(Session session, params string[] parameters)
        {
            var action = parameters[0].ToLowerInvariant();
            var name = string.Join(" ", parameters.Skip(1)).Trim();

            string Name(uint id) => PlayerManager.FindByGuid(id)?.Name ?? $"character {id}";

            List<uint> Ids(string setting) => (PropertyManager.GetString(setting).Item ?? "")
                .Split(new[] { ',', ' ', ';' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(p => uint.TryParse(p, out var id) ? id : 0).Where(id => id != 0).Distinct().ToList();

            if (action == "list")
            {
                var on = PropertyManager.GetBool("pk_farm_guard").Item;
                var farmed = PkFarmGuard.FarmedOut();
                var blocked = Ids("pk_farm_blocked");
                var exempt = Ids("pk_farm_exempt");

                CommandHandlerHelper.WriteOutputInfo(session,
                    $"PK farm guard is {(on ? "on" : "OFF (pk_farm_guard)")}. Limits: {PropertyManager.GetLong("pk_farm_deaths_limit").Item} deaths in {PropertyManager.GetDouble("pk_farm_deaths_hours").Item:0.#}h, "
                    + $"{PropertyManager.GetLong("pk_farm_burst_limit").Item} in {PropertyManager.GetDouble("pk_farm_burst_minutes").Item:0.#}min, "
                    + $"{PropertyManager.GetLong("pk_farm_pair_limit").Item} credits per killer and victim in {PropertyManager.GetDouble("pk_farm_pair_hours").Item:0.#}h.\n"
                    + $"Farmed out now ({farmed.Count}): {(farmed.Count == 0 ? "nobody" : string.Join(", ", farmed.Take(60).Select(f => $"{Name(f.characterId)} ({f.deaths}{(exempt.Contains(f.characterId) ? ", exempt" : "")})")))}\n"
                    + $"Blocked by hand ({blocked.Count}): {(blocked.Count == 0 ? "nobody" : string.Join(", ", blocked.Select(Name)))}\n"
                    + $"Exempt ({exempt.Count}): {(exempt.Count == 0 ? "nobody" : string.Join(", ", exempt.Select(Name)))}");
                return;
            }

            if (action != "check" && action != "block" && action != "unblock" && action != "exempt" && action != "unexempt")
            {
                CommandHandlerHelper.WriteOutputInfo(session, "Usage: /pkfarm list | check <name> | block <name> | unblock <name> | exempt <name> | unexempt <name>");
                return;
            }

            var target = name.Length == 0 ? null : PlayerManager.FindByName(name);
            if (target == null)
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"No character named \"{name}\".");
                return;
            }

            var id = target.Guid.Full;

            if (action == "check")
            {
                var (inWindow, inBurst) = PkFarmGuard.DeathCounts(id, target.Account?.AccountId);
                var deathsLimit = PropertyManager.GetLong("pk_farm_deaths_limit").Item;
                var burstLimit = PropertyManager.GetLong("pk_farm_burst_limit").Item;
                var farmed = (deathsLimit > 0 && inWindow >= deathsLimit) || (burstLimit > 0 && inBurst >= burstLimit);
                var state = PkFarmGuard.IsBlocked(id) ? "blocked by hand: gives no PK quest credit"
                    : PkFarmGuard.IsExempt(id) ? "exempt: always gives credit (the limit per killer still applies)"
                    : farmed ? "farmed out: gives no PK quest credit right now"
                    : "gives PK quest credit";

                CommandHandlerHelper.WriteOutputInfo(session,
                    $"{target.Name}: {inWindow} PK deaths in the last {PropertyManager.GetDouble("pk_farm_deaths_hours").Item:0.#}h (limit {deathsLimit}), "
                    + $"{inBurst} in the last {PropertyManager.GetDouble("pk_farm_burst_minutes").Item:0.#}min (limit {burstLimit}), counted with its account. It {state}.");
                return;
            }

            var setting = action.EndsWith("block") ? "pk_farm_blocked" : "pk_farm_exempt";
            var ids = Ids(setting);
            var adding = !action.StartsWith("un");

            if (adding == ids.Contains(id))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"{target.Name} is {(adding ? "already" : "not")} on that list.");
                return;
            }

            if (adding)
                ids.Add(id);
            else
                ids.Remove(id);

            if (!PropertyManager.ModifyString(setting, string.Join(",", ids)))
            {
                CommandHandlerHelper.WriteOutputInfo(session, $"The {setting} setting could not be changed.");
                return;
            }

            CommandHandlerHelper.WriteOutputInfo(session, action switch
            {
                "block" => $"{target.Name} is blocked: killing it gives nobody PK quest credit, until /pkfarm unblock.",
                "unblock" => $"{target.Name} is no longer blocked.",
                "exempt" => $"{target.Name} is exempt: it is never treated as farmed out, until /pkfarm unexempt.",
                _ => $"{target.Name} is no longer exempt.",
            });
        }
    }
}
