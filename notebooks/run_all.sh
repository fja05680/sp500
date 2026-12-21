#!/usr/bin/env bash
# Run every notebook in order, from any directory.
# Stops at the first notebook that fails, or if the rebuilt history
# doesn't end with the current constituents.
set -euo pipefail

cd "$(dirname "$0")"

run() {
    echo "== $1"
    jupyter nbconvert --to notebook --execute --inplace "$1"
}

run fetch_constituents.ipynb
run build_history.ipynb

# The correctness check: the last row of the history must match the current list.
python3 - <<'EOF'
import sys
import pandas as pd
hist = pd.read_csv('../S&P 500 Historical Components.csv')
last = set(hist['tickers'].iloc[-1].split(','))
current = set(pd.read_csv('../S&P 500 Current Components.csv')['Symbol'])
diff = sorted(current - last) + sorted(last - current)
if diff:
    print('diff is not empty:', diff)
    print('inputs/sp500_changes.csv is missing a change or has a wrong one.')
    sys.exit(1)
print('diff: []')
EOF

run snapshot_from_historical.ipynb
run build_ticker_intervals.ipynb
run snapshot_from_intervals.ipynb

echo "All notebooks ran."
