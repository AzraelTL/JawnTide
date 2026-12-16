using System;
using System.IO;
using System.Text;

using log4net;

using ACE.Server.Managers;

namespace ACE.Server.Entity
{
    /// <summary>
    /// JawnTide: the movement record. One text file a day, Logs/Movement_2026-12-16.txt, one line per jump (and per
    /// 5 seconds of movement when asked for), kept apart from the server log so it can be searched later.
    /// Settings move_log and move_log_days. See Ops/CHEAT-FLAGS.md.
    /// </summary>
    public static class MoveLog
    {
        private static readonly ILog log = LogManager.GetLogger(System.Reflection.MethodBase.GetCurrentMethod().DeclaringType);

        private static readonly object sync = new object();

        private static StreamWriter writer;
        private static string writerDay;
        private static DateTime nextFlush;
        private static DateTime nextError;

        public static string Directory
        {
            get
            {
                var here = Path.Combine(System.IO.Directory.GetCurrentDirectory(), "Logs");

                return System.IO.Directory.Exists(here) ? here : Path.Combine(AppContext.BaseDirectory, "Logs");
            }
        }

        /// <summary>
        /// kind = JUMP or MOVE. The line is: time (UTC), kind, then the details
        /// </summary>
        public static void Write(string kind, string details)
        {
            var now = DateTime.UtcNow;

            try
            {
                lock (sync)
                {
                    var day = now.ToString("yyyy-MM-dd");

                    if (writer == null || day != writerDay)
                    {
                        writer?.Dispose();
                        writer = null;

                        var dir = Directory;
                        System.IO.Directory.CreateDirectory(dir);

                        writer = new StreamWriter(new FileStream(Path.Combine(dir, $"Movement_{day}.txt"), FileMode.Append, FileAccess.Write, FileShare.ReadWrite), new UTF8Encoding(false));
                        writerDay = day;

                        RemoveOld(dir, now);
                    }

                    writer.Write(now.ToString("yyyy-MM-dd HH:mm:ss"));
                    writer.Write(' ');
                    writer.Write(kind);
                    writer.Write(' ');
                    writer.WriteLine(details);

                    // on disk within a couple of seconds, without a write to disk per line
                    if (now >= nextFlush)
                    {
                        writer.Flush();
                        nextFlush = now.AddSeconds(2.0);
                    }
                }
            }
            catch (Exception ex)
            {
                // never in the way of the game, and never a flood
                if (now >= nextError)
                {
                    nextError = now.AddMinutes(10);
                    log.Error($"[MOVELOG] could not write the movement record: {ex.Message}");
                }

                lock (sync)
                {
                    try { writer?.Dispose(); } catch { }
                    writer = null;
                }
            }
        }

        private static void RemoveOld(string dir, DateTime now)
        {
            var days = PropertyManager.GetLong("move_log_days").Item;

            if (days <= 0)
                return;

            foreach (var file in System.IO.Directory.GetFiles(dir, "Movement_*.txt"))
            {
                var name = Path.GetFileNameWithoutExtension(file).Substring("Movement_".Length);

                if (DateTime.TryParseExact(name, "yyyy-MM-dd", null, System.Globalization.DateTimeStyles.AssumeUniversal | System.Globalization.DateTimeStyles.AdjustToUniversal, out var date)
                    && date < now.Date.AddDays(-days))
                {
                    try { File.Delete(file); } catch { }
                }
            }
        }
    }
}
