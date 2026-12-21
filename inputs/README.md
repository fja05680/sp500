# Inputs

The two curated files that every data file in this repository is built from. `notebooks/build_history.ipynb` starts from the 1996-01-02 membership in `sp500_start.csv` and applies the changes in `sp500_changes.csv`, one date at a time.

## `sp500_start.csv`

The 500 S&P 500 constituents on 1996-01-02, the first trading day of 1996, under the tickers that traded that day.

- Columns: `date,ticker,company`. Every row has the same date, and company names are the ones in use in 1996.
- This file is fixed. Change it only if a dated source shows that a 1996-01-02 member is missing, shouldn't be there, or has the wrong ticker.
- Every change in `sp500_changes.csv` must be dated after 1996-01-02.

How it was derived from the original *Trading Evolved* list is explained in [../archive/README.md](../archive/README.md).

## `sp500_changes.csv`

Every change to the index since 1996-01-02, one row per ticker added or removed. This is the only file that changes in a routine update.

| Column | Meaning |
|---|---|
| `date` | The effective date: the first trading day on which the change applies (`YYYY-MM-DD`). |
| `action` | `add` or `remove`. |
| `ticker` | The ticker as it traded on that date. Share classes use a dot, as in `BRK.B`. |
| `company` | The company name at the time. |
| `reason` | Why the ticker was added or removed (see below). |
| `related` | The other ticker involved: the company it replaced or was replaced by, the other side of a rename, or the parent of a spin-off. |
| `note` | Any detail worth keeping, especially where the date or ticker needed checking. |
| `source` | A link that confirms the date, ideally an S&P Dow Jones Indices announcement. |

Values of `reason`:

- `replacement`: added to replace a company that left the index.
- `market cap`: removed because the company no longer met S&P's size or other criteria.
- `acquired`: removed because the company was acquired or merged.
- `spin-off`: added as a spin-off from a member (`related` is the parent).
- `rename`: the company's ticker changed (see below).
- `bankruptcy`: removed after a bankruptcy filing.
- `domicile`: removed because the company moved its place of incorporation abroad, as several did in 2009.

Only `date`, `action` and `ticker` affect the output. The other columns are there so each change can be checked.

### Rules

- **Keep the rows in date order.** Rows on the same date can go in any order. The notebook groups them by date.
- **A ticker change is a remove plus an add** on the first day the new ticker traded, both with reason `rename`, each with the other ticker in `related`.
- **A ticker can't be removed and added on the same date.** This comes up when one member acquires another and takes over its ticker. For example, Chemical Banking (CHL) acquired the old Chase Manhattan (CMB), took the Chase name, and began trading as CMB on 1996-04-01. In full, that day would be: remove CMB (the old Chase), remove CHL, add CMB (Chemical under its new ticker). Since CMB can't be both removed and added, record only the net change: a single row removing CHL. CMB stays in the index, now for the merged company. Explain it in the row's `note`.
- **Use the effective date, not the announcement date.** S&P usually announces a change several days before it takes effect, and a change "prior to the open" on a given day takes effect that day.

## How to update

1. Compare the last row of `S&P 500 Historical Components.csv` with the current constituents on the Wikipedia page [List of S&P 500 companies](https://en.wikipedia.org/wiki/List_of_S%26P_500_companies).
2. For each difference, find the change in the change log on Wikipedia's [Historical components of the S&P 500](https://en.wikipedia.org/wiki/Historical_components_of_the_S%26P_500) page, then confirm the effective date with S&P Dow Jones Indices' announcement. The Wikipedia log leaves out ticker renames and sometimes gives the announcement date instead of the effective date. Add each confirmed error to [../wikipedia/wikipedia_discrepancies.md](../wikipedia/wikipedia_discrepancies.md).
3. Add the rows to `sp500_changes.csv`.
4. Run all the notebooks in order with `notebooks/run_all.sh`. See [../notebooks/README.md](../notebooks/README.md).
5. The script stops if the rebuilt history doesn't end with the current constituents (the `diff` check in `build_history.ipynb` isn't `[]`). That means `sp500_changes.csv` is missing a change or has a wrong one.

The packages the notebooks need are listed in `requirements.txt` in the repository root.
