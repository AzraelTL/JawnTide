using System;
using System.Collections.Generic;
using System.Linq;

using ACE.Entity.Enum;
using ACE.Server.Entity;
using ACE.Server.Managers;
using ACE.Server.Network;

namespace ACE.Server.Command.Handlers
{
    public static class BannedNameCommands
    {
        // banword add <word> | remove <word> | list | check
        [CommandHandler("banword", AccessLevel.Admin, CommandHandlerFlag.None, 1,
            "Words that may not appear in a character name or custom title (the banned_name_words setting).",
            "add <word> | remove <word> | list | check\n"
            + "add / remove: changes the list at once, no restart. A word is matched anywhere in a name, ignoring case, spaces and punctuation.\n"
            + "list: shows the words.\n"
            + "check: lists the existing characters whose name contains one of the words (nothing is changed; use /rename).")]
        public static void HandleBanWord(Session session, params string[] parameters)
        {
            var action = parameters[0].ToLowerInvariant();
            var word = string.Join(" ", parameters.Skip(1)).Trim().Trim(',').Trim();

            var current = (PropertyManager.GetString("banned_name_words").Item ?? "")
                .Split(new[] { ',', ';' }, StringSplitOptions.RemoveEmptyEntries)
                .Select(w => w.Trim()).Where(w => w.Length > 0).ToList();

            switch (action)
            {
                case "list":
                    CommandHandlerHelper.WriteOutputInfo(session, current.Count == 0
                        ? "No banned name words are set."
                        : $"Banned name words ({current.Count}): {string.Join(", ", current)}");
                    return;

                case "check":
                {
                    if (current.Count == 0)
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, "No banned name words are set.");
                        return;
                    }

                    var hits = new List<string>();
                    foreach (var player in PlayerManager.GetAllPlayers())
                    {
                        var found = BannedNameWords.Find(player.Name);
                        if (found != null)
                            hits.Add($"{player.Name} ({found})");
                    }

                    hits.Sort(StringComparer.OrdinalIgnoreCase);
                    CommandHandlerHelper.WriteOutputInfo(session, hits.Count == 0
                        ? "No existing character has a banned word in its name."
                        : $"{hits.Count} existing character(s) with a banned word in the name: {string.Join(", ", hits.Take(100))}{(hits.Count > 100 ? ", ..." : "")}");
                    return;
                }

                case "add":
                case "remove":
                {
                    if (word.Length == 0 || word.Contains(',') || word.Contains(';'))
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, $"Usage: /banword {action} <word>  (one word or phrase, no commas)");
                        return;
                    }

                    var index = current.FindIndex(w => w.Equals(word, StringComparison.OrdinalIgnoreCase));

                    if (action == "add")
                    {
                        if (index >= 0)
                        {
                            CommandHandlerHelper.WriteOutputInfo(session, $"\"{word}\" is already on the list.");
                            return;
                        }
                        current.Add(word);
                    }
                    else
                    {
                        if (index < 0)
                        {
                            CommandHandlerHelper.WriteOutputInfo(session, $"\"{word}\" is not on the list.");
                            return;
                        }
                        current.RemoveAt(index);
                    }

                    if (!PropertyManager.ModifyString("banned_name_words", string.Join(",", current)))
                    {
                        CommandHandlerHelper.WriteOutputInfo(session, "The banned_name_words setting could not be changed.");
                        return;
                    }

                    CommandHandlerHelper.WriteOutputInfo(session, action == "add"
                        ? $"\"{word}\" added. New names and titles containing it are refused from now on ({current.Count} word(s) on the list). /banword check lists existing characters that have it."
                        : $"\"{word}\" removed ({current.Count} word(s) on the list).");
                    return;
                }

                default:
                    CommandHandlerHelper.WriteOutputInfo(session, "Usage: /banword add <word> | remove <word> | list | check");
                    return;
            }
        }
    }
}
