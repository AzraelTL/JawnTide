using System;
using System.Collections.Generic;
using System.Numerics;

using ACE.Server.Physics.Animation;

namespace ACE.Server.Entity
{
    /// <summary>
    /// JawnTide: compares the movement a client reports for its own character with what the server's own
    /// numbers for that character allow.
    ///
    /// This only measures. Nothing here changes what the server accepts, what the client is sent or what
    /// other players see; the caller writes each finding to the server log as a [FLAG] line for staff.
    ///
    /// Every limit is the most the character could do with no burden at all, using the highest skill the
    /// server has had for it in the last 10 to 20 seconds, so a finding means "more than this character
    /// can do", not "more than it was doing".
    /// </summary>
    public class MovementFlags
    {
        /// <summary>
        /// A skill value is kept for this long after the server last had it (the client learns of a change a moment later than the server)
        /// </summary>
        public const double HoldSeconds = 10.0;

        /// <summary>
        /// Travel speed is averaged over at least this long
        /// </summary>
        public const double WindowSeconds = 15.0;

        /// <summary>
        /// A position that arrives this long after the one before it comes after a silence (lag, or the player stood still).
        /// What a client held back during a silence can arrive in several pieces, so a window is not closed until
        /// positions have been arriving normally for this long
        /// </summary>
        public const double SteadySeconds = 1.5;

        /// <summary>
        /// Twice the game's gravity: a jump of height h leaves the ground at sqrt(h * 19.6)
        /// </summary>
        public const double TwiceGravity = 19.6;

        // ---- skills, held at their recent highest ----

        private DateTime holdStart;

        private uint runSkill;
        private uint runSkillBefore;
        private uint jumpSkill;
        private uint jumpSkillBefore;

        public DateTime NextSkillSample;

        public uint RunSkill => Math.Max(runSkill, runSkillBefore);

        public uint JumpSkill => Math.Max(jumpSkill, jumpSkillBefore);

        /// <summary>
        /// The server's current Run and Jump skill for the character
        /// </summary>
        public void NoteSkills(DateTime now, uint run, uint jump)
        {
            var held = (now - holdStart).TotalSeconds;

            if (held >= HoldSeconds || held < 0)
            {
                // a new slot. The slot before stays as a fallback, unless nothing was noted for that long
                var stale = held >= HoldSeconds * 2 || held < 0;

                runSkillBefore = stale ? 0 : runSkill;
                jumpSkillBefore = stale ? 0 : jumpSkill;

                runSkill = 0;
                jumpSkill = 0;

                holdStart = now;
            }

            if (run > runSkill) runSkill = run;
            if (jump > jumpSkill) jumpSkill = jump;
        }

        /// <summary>
        /// Fastest ground speed (m/s) for a Run skill, carrying nothing
        /// </summary>
        public static float MaxRunSpeed(uint runSkill)
        {
            return MotionInterp.RunAnimSpeed * (float)MovementSystem.GetRunRate(0.0f, (int)Math.Min(runSkill, int.MaxValue), 1.0f);
        }

        /// <summary>
        /// Fastest upward take-off speed (m/s) for a Jump skill: a full-power jump, carrying nothing
        /// </summary>
        public static float MaxJumpSpeed(uint jumpSkill)
        {
            return (float)Math.Sqrt(MovementSystem.GetJumpHeight(0.0f, jumpSkill, 1.0f, 1.0f) * TwiceGravity);
        }

        /// <summary>
        /// The lowest Run skill that reaches a ground speed, as text
        /// </summary>
        public static string NeededRunSkill(float speed)
        {
            var top = MaxRunSpeed(800);

            if (speed > top * 1.001f)
                return "none";      // faster than any skill gives

            // the last skill value before the top speed
            if (speed > MaxRunSpeed(799))
                return "800";

            var share = (speed - 4.0f) / 11.0f;

            if (share <= 0.0f)
                return "0";

            return ((int)Math.Ceiling(200.0 * share / (1.0 - share))).ToString();
        }

        /// <summary>
        /// The lowest Jump skill whose full-power jump reaches an upward take-off speed, as text
        /// </summary>
        public static string NeededJumpSkill(float up)
        {
            var height = up * up / TwiceGravity;

            var share = (height - 0.05) / 22.2;

            if (share >= 1.0)
                return "none";      // higher than any skill gives

            if (share <= 0.0)
                return "0";

            return ((int)Math.Ceiling(1300.0 * share / (1.0 - share))).ToString();
        }

        /// <summary>
        /// A jump as the client sent it: its take-off speed (relative to the way the character faces) and its power.
        /// Returns the details when it is more than the character can do, otherwise null
        /// </summary>
        public string CheckJump(Vector3 velocity, float power, double ratio)
        {
            if (!float.IsFinite(velocity.X) || !float.IsFinite(velocity.Y) || !float.IsFinite(velocity.Z))
                return " speed=not-a-number";

            // a jump with no power takes its speed from whatever the character was already doing
            if (!(power >= 0.001f))
                return null;

            if (ratio < 1.0 || double.IsNaN(ratio))
                ratio = 1.0;

            var run = RunSkill;
            var jump = JumpSkill;

            var maxAlong = MaxRunSpeed(run);
            var maxUp = MaxJumpSpeed(jump);

            var along = MathF.Sqrt(velocity.X * velocity.X + velocity.Y * velocity.Y);
            var up = velocity.Z;

            var alongOver = along > maxAlong * ratio + 0.25;
            var upOver = up > maxUp * ratio + 0.25;

            if (!alongOver && !upOver)
                return null;

            var details = "";

            if (upOver)
                details += $" up={up:0.0} maxUp={maxUp:0.0} jumpSkill={jump} needsJump={NeededJumpSkill(up)}";

            if (alongOver)
                details += $" along={along:0.0} maxAlong={maxAlong:0.0} runSkill={run} needsRun={NeededRunSkill(along)}";

            return details;
        }

        // ---- positions ----

        private struct Window
        {
            public DateTime Start;
            public double Length;
            public bool NotJudged;
            public double Distance;
            public double Descent;
            public uint RunSkill;
            public float FarthestMove;
            public double FarthestMoveGap;
        }

        private DateTime lastReport;
        private DateTime lastSilence;

        // two windows, half a window apart, so a short stretch is never split evenly between two
        private readonly Window[] windows = new Window[2];

        /// <summary>
        /// Start over: the character was moved by the server (teleport, portal, death, ...)
        /// </summary>
        public void Reset(DateTime now)
        {
            lastReport = now;

            windows[0] = new Window { Start = now, Length = WindowSeconds };
            windows[1] = new Window { Start = now, Length = WindowSeconds / 2, NotJudged = true };
        }

        /// <summary>
        /// A position from the client that the server has accepted.
        /// along = metres over the ground since the position before it, descent = metres it is lower (0 when not lower).
        /// Returns the details when the character travelled further than it can, otherwise null
        /// </summary>
        public string NoteReport(DateTime now, float along, float descent, double ratio)
        {
            if (lastReport == default(DateTime))
            {
                Reset(now);
                return null;
            }

            if (!float.IsFinite(along) || !float.IsFinite(descent))
                return null;

            if (ratio < 1.0 || double.IsNaN(ratio))
                ratio = 1.0;

            var gap = Math.Max((now - lastReport).TotalSeconds, 0.0);

            lastReport = now;

            if (gap > SteadySeconds)
                lastSilence = now;

            var sinceSilence = (now - lastSilence).TotalSeconds;
            var steady = sinceSilence >= SteadySeconds || sinceSilence < 0.0;

            var run = RunSkill;

            string found = null;

            for (var i = 0; i < windows.Length; i++)
            {
                windows[i].Distance += along;
                windows[i].Descent += descent;

                if (run > windows[i].RunSkill)
                    windows[i].RunSkill = run;

                if (along > windows[i].FarthestMove)
                {
                    windows[i].FarthestMove = along;
                    windows[i].FarthestMoveGap = gap;
                }

                // The time is measured from the position the window started at to this one, as the server received them.
                // A window only ends at a position, so the time a client was silent and the distance it then reports
                // for that time fall in the same window
                var elapsed = (now - windows[i].Start).TotalSeconds;

                if (elapsed >= 0.0 && (elapsed < windows[i].Length || !steady && elapsed < WindowSeconds * 4))
                    continue;

                if (!windows[i].NotJudged && found == null && elapsed > 0.0)
                {
                    var maxSpeed = MaxRunSpeed(windows[i].RunSkill);

                    // sliding down a steep slope adds no more over the ground than the height lost
                    var allowed = maxSpeed * ratio * elapsed + windows[i].Descent + 5.0;

                    if (windows[i].Distance > allowed)
                    {
                        var average = windows[i].Distance / elapsed;

                        found = $" avg={average:0.0} maxSpeed={maxSpeed:0.0} times={average / maxSpeed:0.00} over={elapsed:0.0}s dist={windows[i].Distance:0}m"
                            + $" farthest={windows[i].FarthestMove:0.0}m/{windows[i].FarthestMoveGap:0.00}s runSkill={windows[i].RunSkill} needsRun={NeededRunSkill((float)average)}";
                    }
                }

                windows[i] = new Window { Start = now, Length = WindowSeconds };
            }

            if (found != null)
            {
                // the same stretch is not reported again by the other window; keep the two half a window apart
                windows[0] = new Window { Start = now, Length = WindowSeconds };
                windows[1] = new Window { Start = now, Length = WindowSeconds / 2, NotJudged = true };
            }

            return found;
        }
    }

    /// <summary>
    /// JawnTide: compares a client's own clock with the server's.
    ///
    /// The client stamps each echo request with its clock. The network can only make a request arrive later,
    /// never earlier, so (server time - client time) has a lowest value it keeps returning to. When a client's
    /// clock runs faster than real time, that difference drops below anything seen before.
    /// </summary>
    public class ClientClockFlags
    {
        /// <summary>
        /// Nothing is judged for this long after the first echo, while the lowest value settles
        /// </summary>
        public const double WarmUpSeconds = 60.0;

        /// <summary>
        /// The gain is measured over about this long
        /// </summary>
        public const double SpanSeconds = 60.0;

        public const double MarkEverySeconds = 10.0;

        /// <summary>
        /// At most one finding in this long. What is gained in between is not lost: it is part of the next finding
        /// </summary>
        public const double NoteEverySeconds = 15.0;

        private bool started;
        private DateTime epoch;
        private double floor;

        // the lowest value as it stood at earlier times, oldest first
        private readonly List<(DateTime Time, double Floor)> marks = new List<(DateTime Time, double Floor)>();
        private DateTime nextMark;
        private DateTime nextNote;

        public void Reset()
        {
            started = false;
            marks.Clear();
        }

        /// <summary>
        /// One echo request. Returns true when the client's clock gained at least 'threshold' seconds on real time
        /// </summary>
        public bool Note(DateTime now, float clientTime, double threshold, out double gained, out double span)
        {
            gained = 0.0;
            span = 0.0;

            if (!float.IsFinite(clientTime))
                return false;

            if (!started)
            {
                started = true;
                epoch = now;
                floor = -clientTime;
                marks.Clear();
                nextMark = now.AddSeconds(WarmUpSeconds);
                return false;
            }

            var offset = (now - epoch).TotalSeconds - clientTime;

            var result = false;

            if (marks.Count > 0)
            {
                // the front is the newest mark that is at least a span old (or the oldest there is)
                while (marks.Count > 1 && (now - marks[1].Time).TotalSeconds >= SpanSeconds)
                    marks.RemoveAt(0);

                var oldest = marks[0];

                var gain = oldest.Floor - offset;

                if (threshold > 0.0 && gain >= threshold && now >= nextNote)
                {
                    gained = gain;
                    span = (now - oldest.Time).TotalSeconds;
                    result = true;
                }
            }

            if (offset < floor)
                floor = offset;

            if (result)
            {
                // measured from here on
                marks.Clear();
                marks.Add((now, floor));
                nextMark = now.AddSeconds(MarkEverySeconds);
                nextNote = now.AddSeconds(NoteEverySeconds);
            }
            else if (now >= nextMark)
            {
                marks.Add((now, floor));
                nextMark = now.AddSeconds(MarkEverySeconds);
            }

            return result;
        }
    }
}
