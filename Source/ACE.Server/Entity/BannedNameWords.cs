using System;
using System.Collections.Generic;
using System.Text;

using ACE.Server.Managers;

namespace ACE.Server.Entity
{
    /// <summary>
    /// JawnTide: the server's own list of words that may not appear in a character name or custom title
    /// (the banned_name_words setting), on top of the game's built-in taboo table.
    /// A word is looked for anywhere in the name, ignoring upper / lower case and anything that isn't a letter
    /// or a digit, so "B a d-W o r d" and "xBadWordx" both contain "badword".
    /// </summary>
    public static class BannedNameWords
    {
        private static string listText;
        private static List<string> words = new List<string>();

        /// <summary>The banned word found in the text, or null</summary>
        public static string Find(string text)
        {
            if (string.IsNullOrEmpty(text))
                return null;

            var setting = PropertyManager.GetString("banned_name_words").Item ?? "";

            if (setting != listText)
            {
                var parsed = new List<string>();

                foreach (var part in setting.Split(new[] { ',', ';', '\n', '\r' }, StringSplitOptions.RemoveEmptyEntries))
                {
                    var word = Squash(part);
                    if (word.Length > 0 && !parsed.Contains(word))
                        parsed.Add(word);
                }

                words = parsed;
                listText = setting;
            }

            var list = words;
            if (list.Count == 0)
                return null;

            var squashed = Squash(text);

            foreach (var word in list)
            {
                if (squashed.Contains(word, StringComparison.Ordinal))
                    return word;
            }

            return null;
        }

        public static bool Contains(string text) => Find(text) != null;

        /// <summary>Lower case, letters and digits only</summary>
        private static string Squash(string text)
        {
            var sb = new StringBuilder(text.Length);

            foreach (var c in text)
            {
                if (char.IsLetterOrDigit(c))
                    sb.Append(char.ToLowerInvariant(c));
            }

            return sb.ToString();
        }
    }
}
