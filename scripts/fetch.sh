#!/usr/bin/env bash
# Download puzzle input for a day into input/DayXX.txt.
# Usage: scripts/fetch.sh [DAY]   (defaults to today's day in AoC's timezone, UTC-5)
# Session cookie: $AOC_SESSION, or the contents of ./.aoc-session (gitignored).
set -euo pipefail
cd "$(dirname "$0")/.."

YEAR=2026
DAY=${1:-$(TZ=America/New_York date +%-d)}
DAY=$((10#$DAY))
FILE=$(printf "input/Day%02d.txt" "$DAY")

if [[ -s "$FILE" ]]; then echo "$FILE already exists"; exit 0; fi

SESSION=${AOC_SESSION:-$(cat .aoc-session 2>/dev/null || true)}
SESSION=$(echo -n "$SESSION" | tr -d '[:space:]')
if [[ -z "$SESSION" ]]; then
  echo "No session cookie: set AOC_SESSION or put it in .aoc-session" >&2; exit 1
fi

mkdir -p input
tmp=$(mktemp)
code=$(curl -sS -o "$tmp" -w '%{http_code}' \
  -A "${AOC_USER_AGENT:-aoc-haskell-fetch-script}" \
  -b "session=$SESSION" \
  "https://adventofcode.com/$YEAR/day/$DAY/input")
if [[ "$code" != 200 ]]; then
  echo "Fetch failed (HTTP $code):" >&2; cat "$tmp" >&2; rm -f "$tmp"; exit 1
fi
mv "$tmp" "$FILE"
echo "Saved $FILE ($(wc -l < "$FILE" | tr -d ' ') lines)"
