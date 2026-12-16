using System;
using System.Linq;
using System.Text;

using ACE.Entity.Enum;
using ACE.Server.Managers;
using ACE.Server.Network;
using ACE.Server.WorldObjects;

namespace ACE.Server.Command.Handlers
{
    public static class MoveWatchCommands
    {
        // watchmove <name> [minutes] | report <name> | off <name> | list
        [CommandHandler("watchmove", AccessLevel.Admin, CommandHandlerFlag.None, 1,
            "Records how fast a character covers ground against the fastest it can run, and every jump it makes.",
            "<name> [minutes] | report <name> | off <name> | list\n"
            + "<name> [minutes]: start watching (default 120 minutes, at most 1440). The character does not have to be online and is told nothing.\n"
            + "report: what has been collected so far. off: the report, then stop and forget. list: everyone being watched.\n"
            + "Each line of the report is a count of 5-second stretches of movement at that pace. 1.00 = its fastest run.\n"
            + "Needs hop_guard at 1 or higher. A restart ends every watch; the [WATCH] MOVE lines stay in the server log.")]
        public static void HandleWatchMove(Session session, params string[] parameters)
        {
            var action = parameters[0].ToLowerInvariant();

            if (action == "list")
            {
                var now = DateTime.UtcNow;
                var all = Player.MoveWatch.Values.OrderBy(e => e.Name).ToList();

                CommandHandlerHelper.WriteOutputInfo(session, all.Count == 0 ? "Nobody is being watched."
                    : "Watched: " + string.Join(", ", all.Select(e => $"{e.Name} ({(e.Until > now ? $"{(e.Until - now).TotalMinutes:0} min left" : "time ran out")}, {e.Windows} stretches)")));
                return;
            }

            var known = action == "report" || action == "off";
            var rest = parameters.Skip(known ? 1 : 0).ToList();

            var minutes = 120;

            if (!known && rest.Count > 1 && int.TryParse(rest[rest.Count - 1], out var asked))
            {
                minutes = Math.Clamp(asked, 1, 1440);
                rest.RemoveAt(rest.Count - 1);
            }

            var name = string.Join(" ", rest).Trim();
            var target = name.Length == 0 ? null : PlayerManager.FindByName(name);

            if (target == null)
            {
                CommandHandlerHelper.WriteOutputInfo(session, name.Length == 0
                    ? "Usage: /watchmove <name> [minutes] | report <name> | off <name> | list"
                    : $"No character named \"{name}\".");
                return;
            }

            var key = target.Name.ToLowerInvariant();

            if (known)
            {
                if (!Player.MoveWatch.TryGetValue(key, out var entry))
                {
                    CommandHandlerHelper.WriteOutputInfo(session, $"{target.Name} is not being watched.");
                    return;
                }

                CommandHandlerHelper.WriteOutputInfo(session, Report(entry));

                if (action == "off")
                {
                    Player.MoveWatch.TryRemove(key, out _);
                    CommandHandlerHelper.WriteOutputInfo(session, $"Stopped watching {target.Name}.");
                }

                return;
            }

            if (PropertyManager.GetLong("hop_guard").Item <= 0)
            {
                CommandHandlerHelper.WriteOutputInfo(session, "hop_guard is 0, so nothing is measured. Set it to 1 or higher first.");
                return;
            }

            var until = DateTime.UtcNow.AddMinutes(minutes);

            Player.MoveWatch.AddOrUpdate(key, new Player.MoveWatchEntry { Name = target.Name, Until = until }, (k, e) => { e.Until = until; return e; });

            var staff = target.Account != null && target.Account.AccessLevel > 0;

            CommandHandlerHelper.WriteOutputInfo(session, $"Watching {target.Name} for {minutes} minutes{(PlayerManager.GetOnlinePlayer(target.Guid) == null ? " (offline now; it starts when the character moves)" : "")}. /watchmove report {target.Name}"
                + (staff ? "\nThis is a staff account: a character with a + is not measured." : ""));
        }

        private static string Report(Player.MoveWatchEntry entry)
        {
            lock (entry)
            {
                if (entry.Windows == 0 && entry.Jumps == 0)
                    return $"{entry.Name}: nothing yet. A stretch is recorded for every 5 seconds the character spends moving, and every jump.";

                if (entry.Windows == 0)
                    return $"{entry.Name}: no 5-second stretch of movement yet.\n" + Jumps(entry);

                var labels = new[] { "under 0.90", "0.90 to 1.00", "1.00 to 1.05", "1.05 to 1.10", "1.10 to 1.20", "1.20 to 1.30", "over 1.30" };
                var over = entry.Buckets.Skip(2).Sum();

                var sb = new StringBuilder();

                sb.Append($"{entry.Name}: {entry.Windows} stretches of movement, {entry.Seconds / 60.0:0.0} minutes, {entry.Metres:0} m, from {entry.First:HH:mm} to {entry.Last:HH:mm} UTC.\n");
                sb.Append($"Pace against its fastest run: average {entry.PaceSum / entry.Windows:0.00}, highest {entry.PaceMax:0.00}, overall {(entry.Seconds > 0 ? entry.Metres / entry.Seconds : 0):0.0} m/s. Faster than its run in {over} of {entry.Windows} ({100.0 * over / entry.Windows:0}%).\n");

                for (var i = 0; i < labels.Length; i++)
                    sb.Append($"  {labels[i],-13} {entry.Buckets[i],5}  {100.0 * entry.Buckets[i] / entry.Windows,3:0}%\n");

                sb.Append($"Positions the hop guard objected to: {entry.Flagged}.\n");
                sb.Append(Jumps(entry));

                return sb.ToString();
            }
        }

        private static string Jumps(Player.MoveWatchEntry e)
        {
            if (e.Jumps == 0)
                return "Jumps: none yet.";

            var sb = new StringBuilder();

            sb.Append($"Jumps: {e.Jumps}, average power claimed {e.PowerSum / e.Jumps:0.00}, average stamina cost {(double)e.CostSum / e.Jumps:0}.\n");
            sb.Append($"  left the ground faster than the power claimed gives: {e.Stronger} ({100.0 * e.Stronger / e.Jumps:0}%){(e.Stronger > 0 ? $", worst {e.StrongerWorst:0.0} times" : "")}\n");
            sb.Append($"  claimed no power at all: {e.NoPower}\n");
            sb.Append($"  at full-power speed: {e.Full} ({100.0 * e.Full / e.Jumps:0}%). Time on the ground before those (estimate): under 0.25s {e.FullGround[0]}, to 0.5s {e.FullGround[1]}, to 1s {e.FullGround[2]}, longer {e.FullGround[3]}\n");
            sb.Append($"  jumped with less stamina than the jump cost: {e.OutOfStamina}");

            return sb.ToString();
        }
    }
}
