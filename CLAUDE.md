# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A data repository of S&P 500 index membership history (1996–present), maintained by Jupyter notebooks. There is no package, build, linter or test suite: the "code" is four notebooks, and the deliverables are the committed CSV files. See README.md for background (the original 1996–2019 data comes from Andreas Clenow's *Trading Evolved*).

Python dependencies used by the notebooks: `pandas`, `wikipedia` (plus `lxml`/`html5lib` for `pd.read_html`), `tqdm`.

## Update pipeline

The routine update (commits titled like "update for YYYY-MM-DD") re-runs every notebook in this order, and each commit touches all of the outputs:

1. **Hand-edit `sp500_changes_since_2019.csv`** with new index changes. This is the only manually curated data file. Format: one row per ticker change, with columns `date,action,ticker,company,reason,related,note,source`. `action` is `add` or `remove`. `reason` is one of `rename`, `spin-off`, `acquired`, `market cap`, `replacement` or `bankruptcy`. `related` is the other ticker involved: the counterpart of a rename or replacement, or the parent of a spin-off. `source` is a link confirming the effective date, ideally an S&P DJI announcement. Only `date`, `action` and `ticker` affect the output; the notebook groups rows by date. Keep the rows in chronological order. The date is the effective date of the change. As of late 2026, Wikipedia keeps its change log on the separate page "Historical components of the S&P 500", no longer on the constituents page. That log is incomplete: it leaves out ticker renames, which go in as a remove plus an add on the rename date (e.g. `EQR`→`VMRK`, `PSKY`→`SKYD`). It also sometimes gives the announcement date instead of the effective date, so dates are checked against S&P Dow Jones Indices press releases.
2. **`sp500.ipynb`**: fetches the current constituents table from the Wikipedia page "List of S&P 500 companies" and writes `sp500.csv`. It needs network access.
3. **`sp500_historical.ipynb`**: loads the original `S&P 500 Historical Components & Changes.csv` (never modified), cleans it, applies each row of the changes file in turn to the previous row's ticker set, and writes `S&P 500 Historical Components & Changes (Updated).csv`. Its `diff` cell compares the last row with `sp500.csv`. **An empty `diff` is the correctness check.** A non-empty one means the changes file is missing or has wrong entries.
4. **`sp500_by_date.ipynb`**: an example that shows the snapshot on a date (`snap_shot`), plus additions and removals since then.
5. **`PIT to Ticker Delta.ipynb`**: converts the point-in-time rows into per-ticker `start_date`/`end_date` intervals and writes `sp500_ticker_start_end.csv`. A ticker can have more than one interval, and an empty `end_date` means it is still in the index.

Execute a notebook headlessly with:
```
jupyter nbconvert --to notebook --execute --inplace sp500_historical.ipynb
```
Notebook outputs are committed, so re-running produces large `.ipynb` diffs, especially in `sp500.ipynb`. That is expected.

## Data model details

- Historical CSVs have two columns, `date,tickers`. `tickers` is a quoted comma-separated string of the full membership on that date. To find membership on date D, take the last row with `date <= D`.
- Cleaning steps in `sp500_historical.ipynb` that apply only to the original file: strip the `-YYYYMM` delisting suffix (`TMC-200006` → `TMC`), apply `sp500_original_corrections.csv`, and dedupe and sort each row.
- `sp500_original_corrections.csv` patches the original file without modifying it. Columns: `start,end,action,ticker,company,note,source`. Each row adds or removes `ticker` in every original row dated on or after `start` and, when `end` is set, before `end`. It does not create rows, so a correction can only touch dates that already exist in the original. The first entry is the LIN fix. Only add a correction when a dated source confirms it.
- Tickers use dot notation for share classes (`BF.B`, `BRK.B`), matching Wikipedia. A symbol change shows up as a remove plus an add, with no link between the old and new symbols.
- Membership is not always exactly 500 tickers (487 in the first row). This is documented in README.md, so don't "fix" it.
