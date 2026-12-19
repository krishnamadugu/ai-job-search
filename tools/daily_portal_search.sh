#!/bin/sh
set -eu

ROOT=/Users/krishna/Documents/GitHub/ai-job-search
BUN=/opt/homebrew/bin/bun
OUT="$ROOT/job_scraper/daily_results"
STAMP=$(TZ=Asia/Kolkata date +%Y-%m-%d)
mkdir -p "$OUT"
cd "$ROOT"

"$BUN" run .agents/skills/freehire-search/cli/src/cli.ts search \
  -q 'Flutter Developer' --country IN --jobage 14 --limit 20 \
  --no-description --format json > "$OUT/freehire-$STAMP.json"

"$BUN" run .agents/skills/linkedin-search/cli/src/cli.ts search \
  -q 'Flutter Developer' -l 'Hyderabad, Telangana, India' \
  --jobage 14 --limit 10 --format json > "$OUT/linkedin-hyderabad-$STAMP.json"

"$BUN" run .agents/skills/linkedin-search/cli/src/cli.ts search \
  -q 'Flutter Developer' -l 'Bengaluru, Karnataka, India' \
  --jobage 14 --limit 10 --format json > "$OUT/linkedin-bengaluru-$STAMP.json"
