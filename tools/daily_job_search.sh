#!/bin/zsh
set -eu
cd /Users/krishna/Documents/GitHub/ai-job-search
export PATH="/opt/anaconda3/bin:/Users/krishna/.local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"
mkdir -p job_scraper
/opt/anaconda3/bin/python3.13 - <<'PY'
from datetime import datetime
from pathlib import Path
import subprocess

log = Path('job_scraper/daily_search.log')
prompt = ('/scrape. Search the configured locations and roles. Save deduplicated results '
          'as the scrape workflow specifies. Do not open application forms, send messages, '
          'or submit applications; those require my review and approval.')
with log.open('a') as output:
    output.write(f'=== {datetime.now().astimezone().isoformat()} ===\n')
    output.flush()
    try:
        result = subprocess.run(['claude', '--print', '--permission-mode', 'dontAsk',
                                 '--no-session-persistence', prompt],
                                stdout=output, stderr=subprocess.STDOUT, timeout=900,
                                check=False)
        output.write(f'Exit code: {result.returncode}\n')
    except subprocess.TimeoutExpired:
        output.write('Timed out after 15 minutes.\n')
PY
