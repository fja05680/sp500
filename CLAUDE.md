# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A data repository of S&P 500 index membership history (1996–present), maintained by Jupyter notebooks. There is no package, build, linter or test suite: the "code" is four notebooks, and the deliverables are the committed CSV files. See README.md for background (the original 1996–2019 data comes from Andreas Clenow's *Trading Evolved*).

Python dependencies used by the notebooks: `pandas`, `wikipedia` (plus `lxml`/`html5lib` for `pd.read_html`), `tqdm`.

## Update pipeline

The routine update (commits titled like "update for YYYY-MM-DD") re-runs every notebook in this order, and each commit touches all of the outputs:

1. **Hand-edit `sp500_changes.csv`** with new index changes. This is the only manually curated data file. Format: one row per ticker change, with columns `date,action,ticker,company,reason,related,note,source`. `action` is `add` or `remove`. `reason` is one of `rename`, `spin-off`, `acquired`, `market cap`, `replacement`, `bankruptcy` or `domicile` (removed because the company moved its place of incorporation abroad, as several did in 2009). `related` is the other ticker involved: the counterpart of a rename or replacement, or the parent of a spin-off. `source` is a link confirming the effective date, ideally an S&P DJI announcement. Only `date`, `action` and `ticker` affect the output; the notebook groups rows by date. Keep the rows in chronological order. The date is the effective date of the change. As of late 2026, Wikipedia keeps its change log on the separate page "Historical components of the S&P 500", no longer on the constituents page. That log is incomplete: it leaves out ticker renames, which go in as a remove plus an add on the rename date (e.g. `EQR`→`VMRK`, `PSKY`→`SKYD`). It also sometimes gives the announcement date instead of the effective date, so dates are checked against S&P Dow Jones Indices press releases. Every confirmed case where Wikipedia is wrong (dates, tickers, missing entries) is recorded in `wikipedia_discrepancies.md`; add to it when a new one is found.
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
- Cleaning steps in `sp500_historical.ipynb` that apply only to the original file: strip the `-YYYYMM` delisting suffix (`TMC-200006` → `TMC`), except for the tokens listed in `sp500_original_keep_suffix.csv`; apply `sp500_original_corrections.csv`; then dedupe and sort each row.
- The pre-2019 tickers are Norgate-style: each company's history is filed under its later ticker (HPQ in 1996, not HWP), and delisted companies carry a `-YYYYMM` suffix. Stripping the suffix merged pairs of different companies that share a base ticker (BankAmerica `BAC-199809` and NationsBank `BAC`). `sp500_original_keep_suffix.csv` keeps the 16 confirmed two-company pairs apart. The other colliding pairs are either the same company listed twice (PX, AET, CA, ESRX, GGP, XL, ...), where deduping is correct, or not yet identified (GRA), and those are left alone. From `start_date` in `sp500_historical.ipynb` on (1996-01-02, the original's first date, so the whole history is now rebuilt), membership is rebuilt from `sp500_changes.csv` instead of the original, using the tickers that traded on each day. `sp500_start_tickers.csv` maps each Norgate name in the original's last row on or before `start_date` to the ticker it traded under on `start_date`. The conversion went back one year at a time (adding that year's changes and renames to `sp500_changes.csv`, redoing the start map for the new date, and changing `start_date`) and stops at 1996, the original's first year. A check: once translated back to Norgate names, the rebuilt rows should match the original, except for changes whose date has been confirmed to differ.
- `sp500_original_corrections.csv` patches the original file without modifying it. Columns: `start,end,action,ticker,company,note,source`. Each row adds or removes `ticker` in every original row dated on or after `start` and, when `end` is set, before `end`. It does not create rows, so a correction can only touch dates that already exist in the original, and it only matters for the start row. It holds two fixes that no longer have any effect now that `start_date` is earlier: C. R. Bard (in the index until 2018-01-03) and Travelers Property Casualty (`TAP.B`, 2002-08-21 to 2004-04-01), which the original lost because its base ticker collides with Coors (`TAP`); `sp500_changes.csv` now adds and removes `TAP.B` itself. A correction can also supply a company to the start row. Only add a correction when a dated source confirms it.
- Tickers use dot notation for share classes (`BF.B`, `BRK.B`), matching Wikipedia. A symbol change shows up as a remove plus an add, with no link between the old and new symbols.
- Membership is not always exactly 500 tickers (between 497 and 507 per row). This is documented in README.md, so don't "fix" it.
