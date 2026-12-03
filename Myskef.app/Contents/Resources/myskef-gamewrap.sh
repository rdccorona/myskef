#!/bin/bash
# legendary starts Epic games through this: "myskef-gamewrap.sh <wine> <game.exe> [options]".
# The game's own output goes to its own file (replaced each start), like Steam
# games, instead of streaming through Myskef's log for the whole session.
d="${SUPPORT:-$HOME/Library/Application Support/Myskef}/logs/programs"
mkdir -p "$d" 2>/dev/null
n=$(basename "${2:-game}"); n="${n%.*}"; n="${n//[^A-Za-z0-9._-]/_}"
echo "$(date) myskef: the game's output goes to logs/programs/$n.log"
exec "$@" >"$d/$n.log" 2>&1 </dev/null
