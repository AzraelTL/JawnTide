using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using log4net;
using MySqlConnector;

using ACE.Common;
using ACE.Entity.Enum;
using ACE.Server.Network;
using ACE.Server.Network.GameMessages.Messages;

namespace ACE.Server.Command.Handlers
{
    /// <summary>
    /// JawnTide: /find NAME searches everything the player owns, on every game account on their website login:
    /// each account's mule, what its characters wear and carry (main pack and side packs) and its house storage chests.
    /// /find bank lists each account's bank balances.
    ///
    /// Which accounts belong together comes from the website (ace_wiki.user_account, filled on jawntide.com/accounts
    /// by typing /wiki CODE with a character on each account). A player who hasn't linked anything searches the
    /// account they are on. The search reads the two item views the website uses (ace_web.market_mule_item and
    /// ace_web.suit_char_item), so it sees what was last saved: something picked up a moment ago can be missing.
    /// </summary>
    public static class FindCommands
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        private const int MaxLines = 40;
        private const int MaxRows = 2000;
        private static readonly TimeSpan Cooldown = TimeSpan.FromSeconds(5);
        private static readonly ConcurrentDictionary<uint, DateTime> lastUse = new ConcurrentDictionary<uint, DateTime>();

        private static readonly (string code, string label)[] BankCurrencies =
        {
            ("pyreals", "Pyreals"), ("pk_trophies", "PK Trophies"), ("luminance", "Luminance"),
            ("key_darkbeat", "Darkbeat keys"), ("key_hera", "Hera keys"), ("key_skeleton", "Skeleton keys"),
        };

        [CommandHandler("find", AccessLevel.Player, CommandHandlerFlag.RequiresWorld, 1,
            "Searches your characters, mules and house chests on every account on your website login.",
            "<part of an item's name>   or   bank\n"
            + "Lists where your matching items are: in a mule, on a character (worn, pack or side pack) or in a house storage chest, "
            + "on every game account you added at jawntide.com/accounts. /find bank shows each account's bank balances.")]
        public static void HandleFind(Session session, params string[] parameters)
        {
            var text = string.Join(" ", parameters).Trim();

            if (text.Length < 2)
            {
                Tell(session, "Usage: /find <part of an item's name> (at least 2 letters), or /find bank.");
                return;
            }

            var now = DateTime.UtcNow;
            if (lastUse.TryGetValue(session.AccountId, out var last) && now - last < Cooldown)
            {
                Tell(session, "Wait a few seconds between searches.");
                return;
            }
            lastUse[session.AccountId] = now;

            var accountId = session.AccountId;
            var cfg = ConfigManager.Config.MySql.Shard;

            Task.Run(() =>
            {
                string reply;
                try
                {
                    using var conn = new MySqlConnection($"server={cfg.Host};port={cfg.Port};user={cfg.Username};password={cfg.Password};database={cfg.Database};{cfg.ConnectionOptions}");
                    conn.Open();

                    var accounts = LinkedAccounts(conn, accountId);

                    reply = text.Equals("bank", StringComparison.OrdinalIgnoreCase)
                        ? Bank(conn, accounts)
                        : Items(conn, accounts, text);
                }
                catch (Exception ex)
                {
                    log.Error($"[FIND] account {accountId} \"{text}\": {ex.Message}");
                    reply = "The search is unavailable right now. Try again in a few minutes.";
                }

                Tell(session, reply);
            });
        }

        private static void Tell(Session session, string message)
        {
            session.Network.EnqueueSend(new GameMessageSystemChat(message, ChatMessageType.Broadcast));
        }

        /// <summary>
        /// The accounts on the same website login as this one (this one first), with the name each is known by there.
        /// Just this account if it isn't on a login, or the website's table can't be read.
        /// </summary>
        private static List<(uint id, string label)> LinkedAccounts(MySqlConnection conn, uint accountId)
        {
            var accounts = new List<(uint id, string label)>();

            try
            {
                using var cmd = conn.CreateCommand();
                cmd.CommandText = "SELECT b.account_id, b.char_name FROM ace_wiki.user_account a JOIN ace_wiki.user_account b ON b.user_id = a.user_id " +
                                  "WHERE a.account_id = @a ORDER BY (b.account_id = @a) DESC, b.added_at, b.account_id LIMIT 50";
                cmd.Parameters.AddWithValue("@a", accountId);

                using var reader = cmd.ExecuteReader();
                while (reader.Read())
                    accounts.Add((Convert.ToUInt32(reader.GetValue(0)), reader.GetString(1) + "'s account"));
            }
            catch (Exception ex)
            {
                log.Debug($"[FIND] ace_wiki.user_account can't be read ({ex.Message}); searching account {accountId} alone");
                accounts.Clear();
            }

            if (accounts.Count == 0)
                accounts.Add((accountId, "this account"));

            return accounts;
        }

        private static string Items(MySqlConnection conn, List<(uint id, string label)> accounts, string text)
        {
            var ids = string.Join(",", accounts.Select(a => a.id));     // numbers from our own table
            var like = "%" + text.Replace("\\", "\\\\").Replace("%", "\\%").Replace("_", "\\_") + "%";

            // where an item is -> how many, and how many in all (stacks)
            var found = new Dictionary<(uint account, string where, string name), (int count, long stack)>();
            var rows = 0;

            using (var cmd = conn.CreateCommand())
            {
                cmd.CommandText =
                    $"SELECT account_Id, CONCAT_WS(' ', material, name), stack_Size, 'mule', NULL FROM ace_web.market_mule_item " +
                    $"WHERE account_Id IN ({ids}) AND CONCAT_WS(' ', material, name) LIKE @q " +
                    $"UNION ALL " +
                    $"SELECT account_Id, name, stack_Size, loc, char_Name FROM ace_web.suit_char_item " +
                    $"WHERE account_Id IN ({ids}) AND name LIKE @q " +
                    $"LIMIT {MaxRows}";
                cmd.Parameters.AddWithValue("@q", like);

                using var reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    rows++;
                    var account = Convert.ToUInt32(reader.GetValue(0));
                    var name = reader.IsDBNull(1) ? "?" : reader.GetString(1);
                    var stack = reader.IsDBNull(2) ? 1 : Convert.ToInt64(reader.GetValue(2));
                    var loc = reader.GetString(3);
                    var who = reader.IsDBNull(4) ? null : reader.GetString(4);

                    var where = loc == "mule" ? "mule"
                        : loc == "house chest" ? $"{who}'s house chest"
                        : $"on {who} ({loc})";

                    var key = (account, where, name);
                    found.TryGetValue(key, out var have);
                    found[key] = (have.count + 1, have.stack + Math.Max(1, stack));
                }
            }

            if (found.Count == 0)
            {
                return $"Nothing matching \"{text}\" on {Describe(accounts)}. " +
                       "(Only saved items are searched: mules, characters' packs and worn gear, and house storage chests.)";
            }

            var sb = new StringBuilder();
            sb.Append($"Found {rows}{(rows >= MaxRows ? "+" : "")} item{(rows == 1 ? "" : "s")} matching \"{text}\" on {Describe(accounts)}:");

            var lines = 0;
            foreach (var account in accounts)
            {
                foreach (var entry in found.Where(f => f.Key.account == account.id).OrderBy(f => f.Key.where).ThenBy(f => f.Key.name))
                {
                    if (lines >= MaxLines)
                        break;

                    var amount = entry.Value.stack > entry.Value.count ? $" x{entry.Value.stack:N0}" : entry.Value.count > 1 ? $" x{entry.Value.count}" : "";
                    sb.Append($"\n  {entry.Key.name}{amount} - {(accounts.Count > 1 ? account.label + ", " : "")}{entry.Key.where}");
                    lines++;
                }
            }

            if (found.Count > lines)
                sb.Append($"\n  ...and {found.Count - lines} more. Use a longer name, or search on the website: jawntide.com/accounts");

            return sb.ToString();
        }

        private static string Bank(MySqlConnection conn, List<(uint id, string label)> accounts)
        {
            var ids = string.Join(",", accounts.Select(a => a.id));
            var balances = new Dictionary<(uint account, string currency), long>();

            using (var cmd = conn.CreateCommand())
            {
                cmd.CommandText = $"SELECT account_Id, currency, amount FROM account_bank WHERE account_Id IN ({ids}) AND amount <> 0";

                using var reader = cmd.ExecuteReader();
                while (reader.Read())
                    balances[(Convert.ToUInt32(reader.GetValue(0)), reader.GetString(1))] = Convert.ToInt64(reader.GetValue(2));
            }

            var sb = new StringBuilder();
            sb.Append($"Bank balances on {Describe(accounts)}:");

            foreach (var account in accounts)
            {
                var have = BankCurrencies
                    .Where(c => balances.ContainsKey((account.id, c.code)))
                    .Select(c => $"{c.label} {balances[(account.id, c.code)]:N0}")
                    .ToList();

                sb.Append($"\n  {account.label}: {(have.Count > 0 ? string.Join(", ", have) : "empty")}");
            }

            return sb.ToString();
        }

        private static string Describe(List<(uint id, string label)> accounts)
        {
            return accounts.Count == 1
                ? (accounts[0].label == "this account" ? "this account (add your other accounts at jawntide.com/accounts to search them too)" : "your account")
                : $"your {accounts.Count} accounts";
        }
    }
}
