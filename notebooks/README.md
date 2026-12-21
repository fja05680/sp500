# Notebooks

The Jupyter notebooks that build the data files in the repository root from the curated files in [../inputs/](../inputs/), plus two examples of using the data. Each notebook reads and writes its files by relative paths, so run it from this folder or with `jupyter nbconvert`, as shown below.

## Build notebooks

Run them in this order. Each one uses the output of the ones before it.

| Notebook | Reads | Writes |
|---|---|---|
| `fetch_constituents.ipynb` | The Wikipedia page [List of S&P 500 companies](https://en.wikipedia.org/wiki/List_of_S%26P_500_companies) | `S&P 500 Current Components.csv` |
| `build_history.ipynb` | `inputs/sp500_start.csv`, `inputs/sp500_changes.csv`, `S&P 500 Current Components.csv` | `S&P 500 Historical Components.csv` |
| `build_ticker_intervals.ipynb` | `S&P 500 Historical Components.csv`, `inputs/sp500_changes.csv`, `S&P 500 Current Components.csv` | `S&P 500 Ticker Intervals.csv` |

- **`fetch_constituents.ipynb`** saves Wikipedia's current constituents table as it is.
- **`build_history.ipynb`** starts from the 1996-01-02 membership and applies each date's changes to the previous date's membership, writing one row per date. Its `diff` cell compares the final row with the current constituents. **It must print `[]`.** Any ticker it lists means `inputs/sp500_changes.csv` is missing a change or has a wrong one.
- **`build_ticker_intervals.ipynb`** turns the historical rows into one row per ticker per stay in the index. Company names come from `inputs/sp500_changes.csv`, or from the current constituents for tickers that have been in the index since 1996. It takes a few minutes.

## Examples

Both examples take a snapshot of the index on one date, set in the variable `snap_shot` (currently `'2023-10-23'`). Change it to any date from 1996-01-02 on.

- **`snapshot_from_historical.ipynb`** finds the members on that date in `S&P 500 Historical Components.csv`. It also lists the tickers added and removed between that date and the current constituents.
- **`snapshot_from_intervals.ipynb`** finds the same members in `S&P 500 Ticker Intervals.csv`, with company names. It then checks that the result matches the historical file.

## Running

To run all five in order, from any directory:

```
notebooks/run_all.sh
```

It stops at the first notebook that fails. After `build_history.ipynb` it also checks that the `diff` is empty, and stops if it isn't.

To run one notebook, from the repository root:

```
jupyter nbconvert --to notebook --execute --inplace notebooks/build_history.ipynb
```

The packages they need are listed in `requirements.txt` in the repository root: install them with `pip install -r requirements.txt`, or however you manage your environment.
