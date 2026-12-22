# sp500

> **December 2026: major update.** The history before 2019 now uses the tickers that traded on each day, as the history since 2019 already did. It used to file each company under its later ticker, as the original list does (minus its `-YYYYMM` date suffixes). For example, Hewlett-Packard appeared as HPQ in 1996, when it traded as HWP. Now it appears as HWP until its ticker changed on 2002-05-06, and as HPQ from then on. The history before 2019 has also been checked year by year against S&P announcements, SEC filings and trading volume. This is now the most thoroughly checked free S&P 500 membership history I know of. Missing members have been restored, wrongly merged companies separated, wrong dates corrected, and more than 1,100 changes linked to a source. Files have been renamed and reorganized, so links to the old names no longer work. See [Renamed and moved files](#renamed-and-moved-files).

S&P 500 index membership from 1996-01-02, the first trading day of 1996, to the present, using the tickers that traded on each day.

## The data files

The three CSV files in this folder are the data. Everything else in the repository is used to build them.

### `S&P 500 Historical Components.csv`

The full membership of the index on every date it changed, from 1996-01-02 to the latest update.

- Columns: `date,tickers`. `tickers` is a quoted, comma-separated list of every member on that date.
- There is one row per date on which the membership changed, not one per trading day.
- Dates are effective dates: the first trading day on which the new membership applies. So every date is a trading day, and the file starts on 1996-01-02 because 1996-01-01, New Year's Day, was a market holiday.
- Tickers are the ones that traded on that day (point in time). Hewlett-Packard is `HWP` until 2002 and `HPQ` after it. Share classes use a dot, as in `BRK.B` and `BF.B`, as Wikipedia does.

The components on a date `D` are the `tickers` of the row where:

```
date = the last date <= D
```

### `S&P 500 Ticker Intervals.csv`

The same history arranged by ticker: the dates on which each ticker entered and left the index.

- Columns: `ticker,company,start_date,end_date`.
- `start_date` is the first date the ticker was a member. `end_date` is the first date it no longer was. An empty `end_date` means the ticker is still in the index.

  For example, suppose an acquired company's stock last trades on Friday, 2026-03-06, and S&P replaces it with another company before the open on Monday, 2026-03-09. The acquired company's `end_date` is 2026-03-09, and its last day as a member is 2026-03-06. The new company's `start_date` is also 2026-03-09, its first day as a member.
- A ticker can have more than one row if it left the index and came back, or if the symbol was later reused by a different company.

The components on a date `D` are the rows where:

```
start_date <= D  and  (end_date is empty  or  end_date > D)
```

### `S&P 500 Current Components.csv`

The current constituents, from the Wikipedia page [List of S&P 500 companies](https://en.wikipedia.org/wiki/List_of_S%26P_500_companies), with Wikipedia's columns: `Symbol,Security,GICS Sector,GICS Sub-Industry,Headquarters Location,Date added,CIK,Founded`.

The last row of the historical file must match this list exactly. That check is how each update is verified.

## Notes on using the data

**A ticker change is a removal plus an addition.** When a member changes its symbol, the old ticker leaves the index and the new one joins on the same day. Nothing in the historical file links the two. For a backtest that is usually what you want: you sell the old symbol, and your strategy picks up the new one if it qualifies. If you need the link, `inputs/sp500_changes.csv` records every rename with the old and new tickers.

**The index doesn't always hold exactly 500 tickers.** Companies with more than one share class in the index (such as Alphabet's `GOOGL` and `GOOG`) count once per class. The timing of additions and removals also leaves a few more or fewer names for a short time. As of 2026-12-04, each row has between 498 and 507 tickers:

```
count  766     (rows)
mean   501.31  (tickers per row)
std    2.11
min    498
25%    500
50%    500
75%    503
max    507
=500   464     (rows with exactly 500 tickers, 61%)
```

**You need price data that covers delisted stocks.** Many of these tickers no longer trade, and several have since been reused by other companies. Free sources such as Yahoo Finance only keep current symbols. For a real backtest you'll need a paid source such as Norgate Data or EODData.

## Where the data comes from

I recommend Andreas Clenow's book *Trading Evolved*, which explains why backtesting equities is harder than one might expect. The original 1996–2019 membership list, `S&P 500 Historical Components & Changes.csv`, came as a download with the book. It is kept unchanged in [archive/](archive/) for reference.

The original list used Norgate-style tickers: each company's history is filed under its later ticker, and delisted companies carry a `-YYYYMM` suffix. The whole history has since been rebuilt, using the tickers that traded on each day, from two curated files in [inputs/](inputs/):

- `sp500_start.csv`: the constituents on 1996-01-02, under the tickers that traded that day;
- `sp500_changes.csv`: every change to the index since then, one row per ticker added or removed, with the reason, a note, and a link to a source where one was found.

The notebooks in [notebooks/](notebooks/) apply the changes to the starting list, date by date, to produce the historical file.

### How the changes were found

**2019 to the present**, at each update:

1. Compare the last row of the history with Wikipedia's current list of constituents.
2. Find each change in the change log on Wikipedia's [Historical components of the S&P 500](https://en.wikipedia.org/wiki/Historical_components_of_the_S%26P_500).
3. Take the effective date from the S&P Dow Jones Indices announcement, not from Wikipedia, which sometimes has the wrong date. Every Wikipedia error found is listed in [wikipedia/wikipedia_discrepancies.md](wikipedia/wikipedia_discrepancies.md).
4. Add ticker renames, which Wikipedia's log leaves out, from company and exchange announcements.

**1996–2018**, converted from the original list (`archive/S&P 500 Historical Components & Changes.csv`) one year at a time, working back from 2018:

1. For each date on which the original's membership changes, identify the companies that joined and left.
2. Record each one under the ticker it traded under on that day.
3. Add the ticker renames, which the original doesn't show, from SEC filings and company announcements.
4. Choose each date from the first of these that is available:
   - **An S&P announcement.** These are online only from about 2009.
   - **Another dated source**: an SEC filing, a company announcement, a news report or an exchange notice.
   - **A volume spike.** Index funds buy a new member at the close on the day before it joins, so its volume that day is several times normal. This effect is well documented (see the sources below). It was used mostly for 2007–2013, and the row's note gives the volume that day against the usual range.
   - **The original list's date**, when none of the above was found. The note says so.

   The evidence usually agreed with the original. Where it didn't, the date or ticker it showed was used, and the note explains the difference.

Sources on the volume spike:

- [Harris & Gurel (1986), EconPapers](https://econpapers.repec.org/RePEc:bla:jfinan:v:41:y:1986:i:4:p:815-29)
- [Lynch & Mendenhall (1997), IDEAS/RePEc](https://ideas.repec.org/a/ucp/jnlbus/v70y1997i3p351-83.html)
- [Cusick, NYU archive](https://archive.nyu.edu/bitstream/2451/25966/2/Cusick.pdf)
- [University of Reading study](https://centaur.reading.ac.uk/18666/1/18666.pdf)
- [LSEG, index reconstitution effect](https://developers.lseg.com/en/article-catalog/article/index-reconstitution-effect)

### How accurate it is

On a randomly chosen date, the membership should match the index exactly, or be off by one ticker for a day or two around a change. Four checks back this up:

- **Both ends are fixed.** The history starts from the original's first row and must end on Wikipedia's current list exactly, which `build_history.ipynb` checks on every update. A change that is missing or wrong anywhere in between leaves a ticker wrong at the end, unless another mistake cancels it out.
- **1996–2019 matches the original.** Translated back into the original's Norgate-style tickers, every rebuilt row matches the original's row for the same date, except where a different date or ticker has been confirmed. This shows that converting to the tickers that traded each day didn't lose or add anyone. For the membership itself in those years, the original list is the main evidence, corrected wherever a source showed it was wrong.
- **The original holds up wherever it can be checked.** Where an S&P announcement, another dated source or a volume spike was found, it almost always agreed with the original's date. For example, 41 of the 44 changes dated by volume matched it. The few that differed were off by a day or two. So the dates that rest on the original alone are very likely right as well.
- **Changes are documented and sourced where possible.** Each row says why the change happened, and most link to a source.

Where some uncertainty remains:

- **Unconfirmed dates.** For 689 of the changes before 2013, mostly before 2009, neither an announcement nor a volume spike was found, and the date is the original list's. Those dates are usually right but could be off by a day or more. Each such row says so in its note.
- **Unconfirmed pairings.** For about 200 changes, it isn't known which addition replaced which removal. This doesn't affect the membership, only the `related` column.

## Folders

- [inputs/](inputs/): the two curated files that everything is built from, and how to update them.
- [notebooks/](notebooks/): the Jupyter notebooks that build the data files, plus two examples of using them.
- [archive/](archive/): the original 1996–2019 list from *Trading Evolved*, and the map used to translate its first row into 1996 tickers.
- [wikipedia/](wikipedia/): every confirmed error found in Wikipedia's S&P 500 pages.

To rebuild the data yourself, `requirements.txt` lists the Python packages the notebooks need.

## Renamed and moved files

The files were reorganized in late 2026. If you used the repository before then, this is where each file went:

| Old name | New name |
|---|---|
| `S&P 500 Historical Components & Changes (Updated).csv` | `S&P 500 Historical Components.csv` |
| `sp500_ticker_start_end.csv` | `S&P 500 Ticker Intervals.csv` |
| `sp500.csv` | `S&P 500 Current Components.csv` |
| `sp500_changes.csv` | `inputs/sp500_changes.csv` |
| `S&P 500 Historical Components & Changes.csv` | `archive/S&P 500 Historical Components & Changes.csv` |
| `sp500_start_tickers.csv` | `archive/sp500_start_tickers.csv` |
| `sp500.ipynb` | `notebooks/fetch_constituents.ipynb` |
| `sp500_historical.ipynb` | `notebooks/build_history.ipynb` |
| `PIT to Ticker Delta.ipynb` | `notebooks/build_ticker_intervals.ipynb` |
| `sp500_by_date.ipynb` | `notebooks/snapshot_from_historical.ipynb` |
| `wikipedia_discrepancies.md` | `wikipedia/wikipedia_discrepancies.md` |
| `sp500_original_corrections.csv` | removed; its two corrections (Travelers Class B in 2002–2004, C. R. Bard in 2018) are now in `inputs/sp500_changes.csv` |
| `sp500_original_keep_suffix.csv` | removed; no longer needed now that the history uses point-in-time tickers |

New files: `inputs/sp500_start.csv`, `notebooks/snapshot_from_intervals.ipynb`, and the READMEs in `inputs/` and `archive/`.

The historical file changed in content as well as name. Before 2019 it now uses the tickers that traded on each day, not the original's Norgate-style tickers.
