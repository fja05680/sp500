# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A data repository of S&P 500 index membership history (1996–present), maintained by Jupyter notebooks. There is no package, build, linter or test suite: the "code" is five notebooks in `notebooks/`, and the deliverables are the committed CSV files. See README.md for background (the original 1996–2019 data comes from Andreas Clenow's *Trading Evolved*).

Python dependencies used by the notebooks are listed, unpinned, in `requirements.txt`: `jupyter`, `pandas`, `lxml` (for `pd.read_html`), `matplotlib` (for `%matplotlib inline`), `tqdm`, `wikipedia`.

## Update pipeline

The routine update (commits titled like "update for YYYY-MM-DD") re-runs every notebook in this order, and each commit touches all of the outputs:

1. **Edit `inputs/sp500_changes.csv`** with new index changes. This is the only data file that changes in routine updates (the other curated input, `inputs/sp500_start.csv`, is fixed). Format: one row per ticker change, with columns `date,action,ticker,company,reason,related,note,source`. `action` is `add` or `remove`. `reason` is one of `rename`, `spin-off`, `acquired`, `market cap`, `replacement`, `bankruptcy` or `domicile` (removed because the company moved its place of incorporation abroad, as several did in 2009). `related` is the other ticker involved: the counterpart of a rename or replacement, or the parent of a spin-off. `source` is a link confirming the effective date, ideally an S&P DJI announcement. Only `date`, `action` and `ticker` affect the output; the notebook groups rows by date. Keep the rows in chronological order. The date is the effective date of the change. As of late 2026, Wikipedia keeps its change log on the separate page "Historical components of the S&P 500", no longer on the constituents page. That log is incomplete: it leaves out ticker renames, which go in as a remove plus an add on the rename date (e.g. `EQR`→`VMRK`, `PSKY`→`SKYD`). It also sometimes gives the announcement date instead of the effective date, so dates are checked against S&P Dow Jones Indices press releases. Every confirmed case where Wikipedia is wrong (dates, tickers, missing entries) is recorded in `wikipedia/wikipedia_discrepancies.md`; add to it when a new one is found.
2. **`notebooks/fetch_constituents.ipynb`**: fetches the current constituents table from the Wikipedia page "List of S&P 500 companies" and writes `S&P 500 Current Components.csv` (in the repo root). It needs network access.
3. **`notebooks/build_history.ipynb`**: starts from `inputs/sp500_start.csv` (the constituents on 1996-01-02), applies each date of the changes file in turn to the previous row's ticker set, and writes `S&P 500 Historical Components.csv`. Its `diff` cell compares the last row with `S&P 500 Current Components.csv`. **An empty `diff` is the correctness check.** A non-empty one means the changes file is missing or has wrong entries.
4. **`notebooks/snapshot_from_historical.ipynb`**: an example that shows the snapshot on a date (`snap_shot`), plus additions and removals since then. **`notebooks/snapshot_from_intervals.ipynb`** shows the same snapshot taken from the ticker intervals file, with company names, and checks it against the historical file.
5. **`notebooks/build_ticker_intervals.ipynb`**: converts the point-in-time rows into per-ticker `start_date`/`end_date` intervals and writes `S&P 500 Ticker Intervals.csv`. A ticker can have more than one interval, and an empty `end_date` means it is still in the index.

`notebooks/run_all.sh` runs all five in this order (fetch, build_history, snapshot_from_historical, build_ticker_intervals, snapshot_from_intervals) and exits non-zero if a notebook fails or the `diff` is not empty. Execute a single notebook headlessly with:
```
jupyter nbconvert --to notebook --execute --inplace notebooks/build_history.ipynb
```
Notebook outputs are committed, so re-running produces large `.ipynb` diffs, especially in `notebooks/fetch_constituents.ipynb`. That is expected.

## Data model details

- Historical CSVs have two columns, `date,tickers`. `tickers` is a quoted comma-separated string of the full membership on that date. To find membership on date D, take the last row with `date <= D`.
- `inputs/sp500_start.csv` (`date,ticker,company`) is the starting membership: the 500 constituents on 1996-01-02, the first trading day of 1996, under the tickers that traded that day. With `inputs/sp500_changes.csv` it is the notebook's only input, and every row of the output is rebuilt from the two. Changes must be dated after its date. Fix it only when a dated source shows a 1996-01-02 member is missing, extra or under the wrong ticker.
- How the start list was made: `archive/` holds the original `S&P 500 Historical Components & Changes.csv` (from *Trading Evolved*, never modified) and `archive/sp500_start_tickers.csv`. No notebook reads them; they are kept as the source of the start list and the evidence for its tickers. The original uses Norgate-style tickers: each company's history is filed under its later ticker (HPQ in 1996, not HWP), and delisted companies carry a `-YYYYMM` suffix. Its first row (1996-01-02) was cleaned by stripping the suffix (except for 16 two-company pairs that share a base ticker, such as BankAmerica `BAC-199809` and NationsBank `BAC`) and deduping (which merges Times Mirror's TMC and TMC.A). It was then translated with the start map (Norgate name → ticker traded on 1996-01-02, with a note and source for each translated ticker). The pre-2019 history was converted one year at a time, back to 1996, by adding each year's changes and renames to `inputs/sp500_changes.csv`. As a check, the rebuilt rows translated back to Norgate names matched the original's rows, except for changes whose date or ticker has been confirmed to differ.
- Tickers use dot notation for share classes (`BF.B`, `BRK.B`), matching Wikipedia. A symbol change shows up as a remove plus an add, with no link between the old and new symbols.
- Membership is not always exactly 500 tickers (between 498 and 507 per row). This is documented in README.md, so don't "fix" it.
