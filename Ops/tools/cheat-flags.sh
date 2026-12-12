#!/usr/bin/env bash
# JawnTide: who has the server flagged, per player, from the server log.
#
#   bash ~/JawnTide/Ops/tools/cheat-flags.sh              last 7 days, one line per player, most flagged first
#   bash ~/JawnTide/Ops/tools/cheat-flags.sh 30           last 30 days
#   bash ~/JawnTide/Ops/tools/cheat-flags.sh 7 "Name"     that player's own lines (newest last)
#
# Reads the log files in ~/jawntide-server/Logs (they survive deploys); falls back to "docker logs ace-server".
# See Ops/CHEAT-FLAGS.md for what each column means.

days="${1:-7}"
who="${2:-}"
logs="${JAWNTIDE_LOGS:-$HOME/jawntide-server/Logs}"
since="$(date -d "$days days ago" +%F)"

read_logs() {
    local files
    files=$(ls -tr "$logs"/ACE_Log.txt* 2>/dev/null)
    if [ -n "$files" ]; then
        cat $files
    else
        docker logs ace-server 2>&1
    fi
}

if [ -n "$who" ]; then
    read_logs | awk -v since="$since" -v who="$who" '
        substr($0, 1, 10) < since { next }
        {
            if (match($0, /^[0-9-]+ [0-9:,.]+ \[[^]]*\] [A-Z]+ +\([^)]*\) /)) msg = substr($0, RLENGTH + 1)
            else if (match($0, /^[0-9-]+ [0-9:,.]+ [A-Z]+ *: /)) msg = substr($0, RLENGTH + 1)
            else next
        }
        index(msg, "[FLAG] ") == 1 && index(msg, " name=\"" who "\" acct=") { print; next }
        index(msg, "MOVEMENT SPEED: " who " trying to move") == 1 { print; next }
        index(msg, "z-pos hacking detected for " who ",") == 1 { print; next }
        index(msg, who " - TimeSync error") == 1 || index(msg, who " - disconnected for speedhacking") == 1 { print; next }
    ' | sort | tail -n 200
    exit 0
fi

out=$(read_logs | awk -v since="$since" '
function num(key) { if (match(msg, " " key "=[0-9.]+")) return substr(msg, RSTART + length(key) + 2, RLENGTH - length(key) - 2) + 0; return 0 }
function seen(n) { if (!(n in last) || ts > last[n]) last[n] = ts; names[n] = 1 }
{
  if (substr($0, 1, 10) < since) next;
  if (match($0, /^[0-9-]+ [0-9:,.]+ \[[^]]*\] [A-Z]+ +\([^)]*\) /)) { lg = substr($0, 1, RLENGTH); msg = substr($0, RLENGTH + 1); sub(/^.*\(/, "", lg); sub(/\) $/, "", lg) }
  else if (match($0, /^[0-9-]+ [0-9:,.]+ [A-Z]+ *: /)) { lg = "ACE.Server.Network.NetworkSession"; msg = substr($0, RLENGTH + 1) }
  else next;
  ts = substr($0, 1, 16);
  if (match(msg, /^\[FLAG\] [A-Z]+ name="[^"]*" acct="[^"]*"/)) {
    s = substr(msg, 1, RLENGTH); k = s; sub(/^\[FLAG\] /, "", k); sub(/ name=.*/, "", k);
    n = s; sub(/^[^"]*"/, "", n); sub(/" acct=.*/, "", n);
    a = s; sub(/^.* acct="/, "", a); sub(/"$/, "", a); acct[n] = a;
    c[n, k] += 1 + num("more"); seen(n);
    if (k == "CLOCK") gain[n] += num("gained");
    if (k == "HOP") { v = num("moved"); if (v > hopmax[n]) hopmax[n] = v; if (msg ~ / kind=standing /) hopstand[n]++; if (msg ~ / kind=(wall|inside) /) hopwall[n]++; if (msg ~ / refused=1/) hoprefused[n]++ }
    if (k == "SPEED") { v = num("times"); if (v > worst[n]) worst[n] = v; v = num("farthest"); if (v > hop[n]) hop[n] = v }
    if (k == "JUMP") { if (num("maxUp") > 0) { v = num("up") / num("maxUp"); if (v > high[n]) high[n] = v } if (num("maxAlong") > 0) { v = num("along") / num("maxAlong"); if (v > high[n]) high[n] = v } }
  }
  else if (msg ~ /^MOVEMENT SPEED: .* trying to move from /) { n = msg; sub(/^MOVEMENT SPEED: /, "", n); sub(/ trying to move from .*/, "", n); c[n, "far"]++; seen(n) }
  else if (msg ~ /^z-pos hacking detected for .*, lastGroundPos/) { n = msg; sub(/^z-pos hacking detected for /, "", n); sub(/, lastGroundPos.*/, "", n); c[n, "zpos"]++; seen(n) }
  else if (lg == "ACE.Server.Network.NetworkSession" && msg ~ / - TimeSync error: [0-9]+ \(diff: /) { n = msg; sub(/ - TimeSync error: .*/, "", n); c[n, "sync"]++; seen(n) }
  else if (lg == "ACE.Server.Network.NetworkSession" && msg ~ / - disconnected for speedhacking$/) { n = msg; sub(/ - disconnected for speedhacking$/, "", n); c[n, "kick"]++; seen(n) }
}
END {
  for (n in names) {
    score = c[n, "HOP"] * 4 + c[n, "CLOCK"] * 3 + c[n, "SPEED"] * 3 + c[n, "JUMP"] * 3 + c[n, "kick"] * 5 + c[n, "sync"] + c[n, "far"] + c[n, "zpos"];
    printf "%d\t%-22s %-14s clock %d (%.1fs gained)  speed %d (worst x%.2f, longest single move %dm)  jump %d (worst x%.2f)  hop %d (longest %dm, from a standstill %d, through a wall %d, refused %d)  | old checks: timesync %d, kicked %d, 50m+ %d, z-pos %d | last %s\n", score, n, (acct[n] == "" ? "-" : acct[n]), c[n, "CLOCK"], gain[n], c[n, "SPEED"], worst[n], hop[n], c[n, "JUMP"], high[n], c[n, "HOP"], hopmax[n], hopstand[n], hopwall[n], hoprefused[n], c[n, "sync"], c[n, "kick"], c[n, "far"], c[n, "zpos"], last[n]
  }
}
' | sort -rn | cut -f2-)

if [ -n "$out" ]; then
    echo "$out"
else
    echo "Nothing flagged in the last $days days"
fi
