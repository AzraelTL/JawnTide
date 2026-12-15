#!/usr/bin/env bash
# JawnTide: what /watchmove has recorded, per character, from the server log.
#
#   bash ~/JawnTide/Ops/tools/move-watch.sh               last 7 days, one block per watched character
#   bash ~/JawnTide/Ops/tools/move-watch.sh 30            last 30 days
#   bash ~/JawnTide/Ops/tools/move-watch.sh 7 "Name"      that character only, with its 15 fastest stretches
#
# pace 1.00 = the fastest that character can run. See Ops/CHEAT-FLAGS.md.

days="${1:-7}"
who="${2:-}"
logs="${JAWNTIDE_LOGS:-$HOME/jawntide-server/Logs}"
since="$(date -d "$days days ago" +%F)"

files=$(ls -tr "$logs"/ACE_Log.txt* 2>/dev/null)
lines=$( { if [ -n "$files" ]; then cat $files; else docker logs ace-server 2>&1; fi; } | awk -v since="$since" -v who="$who" '
    substr($0, 1, 10) < since { next }
    index($0, "[WATCH] MOVE name=\"") == 0 { next }
    who != "" && index($0, "[WATCH] MOVE name=\"" who "\" ") == 0 { next }
    { print }')

if [ -z "$lines" ]; then
    echo "Nothing recorded in the last $days days${who:+ for $who}"
    exit 0
fi

echo "$lines" | awk '
function val(key) { if (match($0, " " key "=-?[0-9.]+")) return substr($0, RSTART + length(key) + 2, RLENGTH - length(key) - 2) + 0; return 0 }
{
    n = $0; sub(/^.*\[WATCH\] MOVE name="/, "", n); sub(/".*/, "", n);
    p = val("pace"); s = val("secs");
    w[n]++; sum[n] += p; secs[n] += s; metres[n] += val("metres"); if (p > max[n]) max[n] = p;
    if (val("peak") > peak[n]) peak[n] = val("peak");
    air[n] += val("air") * s; flagged[n] += val("flagged");
    b = (p < 0.90) ? 0 : (p < 1.00) ? 1 : (p < 1.05) ? 2 : (p < 1.10) ? 3 : (p < 1.20) ? 4 : (p < 1.30) ? 5 : 6;
    c[n, b]++;
    if (!(n in first)) first[n] = substr($0, 1, 16); last[n] = substr($0, 1, 16);
}
END {
    split("under 0.90,0.90 to 1.00,1.00 to 1.05,1.05 to 1.10,1.10 to 1.20,1.20 to 1.30,over 1.30", label, ",");
    for (n in w) {
        over = c[n, 2] + c[n, 3] + c[n, 4] + c[n, 5] + c[n, 6];
        printf "%s: %d stretches, %.1f minutes moving, %s to %s\n", n, w[n], secs[n] / 60, first[n], last[n];
        printf "  pace: average %.2f, highest %.2f, fastest single position %.2f | faster than its run in %d of %d (%d%%) | in the air %d%% of the time | hop guard objections %d\n", sum[n] / w[n], max[n], peak[n], over, w[n], 100 * over / w[n], 100 * air[n] / secs[n], flagged[n];
        for (b = 0; b < 7; b++) printf "    %-13s %5d  %3d%%\n", label[b + 1], c[n, b], 100 * c[n, b] / w[n];
    }
}'

if [ -n "$who" ]; then
    echo "Fastest 15 stretches:"
    echo "$lines" | sed -E 's/^([0-9-]+ [0-9:]+)[^[]*\[[^]]*\][^[]*\[WATCH\] MOVE name="[^"]*" acct="[^"]*" /\1 /' | awk '{ p = $0; sub(/^.* pace=/, "", p); sub(/ .*/, "", p); print p "\t" $0 }' | sort -rn | head -15 | cut -f2-
fi
