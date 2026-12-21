# sp500

##### Current List of S&P 500 companies retrieved from the Wikipedia: `S&P 500 Current Components.csv` 
##### Historical Lists of S&P 500 components since 1996: `S&P 500 Historical Components.csv`
##### Example code to retrieve a snapshot of the S&P 500 components on a certain date: `notebooks/snapshot_from_historical.ipynb`

### Description of Files

- `S&P 500 Historical Components.csv`: contains historical S&P 500 index membership from 1996 til MM-DD-YYYY.  Output from 'notebooks/build_history.ipynb' 
- `S&P 500 Historical Components & Changes.csv`: original historical S&P 500 index membership csv file.  Input to 'notebooks/build_history.ipynb'
- `sp500_changes_since_2019.csv`: S&P 500 composition changes since 2019, one row per ticker added or removed, with the reason and a source.  Input to 'notebooks/build_history.ipynb'
- `sp500_original_corrections.csv`: corrections to the original 1996-2019 list (currently the missing LIN), each with a note and a source.  Input to 'notebooks/build_history.ipynb'
- `sp500_original_keep_suffix.csv`: delisted companies in the original list whose `-YYYYMM` suffix is kept so they aren't merged with a later company that took over their ticker.  Input to 'notebooks/build_history.ipynb'
- `S&P 500 Current Components.csv`: composition of S&P 500.  Output from 'notebooks/fetch_constituents.ipynb'.  Input to 'notebooks/build_history.ipynb'

- `notebooks/fetch_constituents.ipynb`: retrieves current S&P 500 composition from Wikipedia and outputs 'S&P 500 Current Components.csv'
- `notebooks/build_history.ipynb`: updates the original `S&P 500 Historical Components & Changes.csv` and outputs `S&P 500 Historical Components.csv`
- `notebooks/snapshot_from_historical.ipynb`: example demonstrates how to retrieve a snap shot of the S&P 500 components on a certain date.  Also lists the symbols that have been added and removed from that date to the present.
- `notebooks/build_ticker_intervals.ipynb`: Convert Point in Time list of Tickers in the S&P 500 to Tickers first and last date in the S&P 500 over the history. Have some instances where tickers come and go multiple times. Data integrity is based on the base ticker list.  Outputs `S&P 500 Ticker Intervals.csv`.

### Notes

(1) I recommend that you get a copy of `Trading Evolved` by Andreas Clenow.  He explains the complexity of backtesting equities.  I got my original list as a download associated with the book.  `S&P 500 Historical Components & Changes.csv` is the original file that I got from him that runs from 1996 to 2019.  Every couple of months, I use the S&P 500 Wikipedia page and update `sp500_changes_since_2019.csv` with any changes that have occurred to the index.  The first thing I do when I update is to compare my latest entry to current Wikipedia page for S&P 500. I see what the differences are.  Wikipedia shows "Selected Changes" not all changes.  The changes section is helpful but not always complete. I have to Google search to get exact dates and the story of what happened. You can't reconstruct the past with only the Wikipedia changes mentioned.  The code I've written merges the original file with the index changes and outputs an updated csv file, e.g. `S&P 500 Historical Components.csv`.  (It also does some data cleaning of the original).

(2) The ticker names are correct on any day you pick from the csv file.  If they are missing later, you can assume they were removed from the index and you sell that position.  Even if the company was not removed but the symbol changed, you sell.  Your algorithm will pick up the new name if it meets your criteria.  So you don't actually need the company name or any other information linking the symbols.

The 1996-2019 part of the list uses a different ticker convention.  The original file uses Norgate-style symbols, not the tickers that traded on each day: each company's history is filed under its later ticker (e.g. Hewlett-Packard appears as HPQ in 1996, when it traded as HWP), and delisted companies carry a `-YYYYMM` suffix.  The notebook strips that suffix, except for 14 delisted companies whose base ticker was later taken over by another index member, which are listed in `sp500_original_keep_suffix.csv`.  For example, BankAmerica stays `BAC-199809` so that it isn't merged with NationsBank (`BAC`).  From 2019 on, tickers are the ones that traded on each day, and a symbol change is recorded as a removal plus an addition.

(3) Andreas is a professional, so I trust that his information is accurate.  In the book, he uses Norgate Data for his stock timeseries data.  Another cheaper alternative is eoddata.  You need this for the delisted and changed symbols in the S&P 500 history.  Yahoo Finance only keeps current stock history.  I'm grateful that they provide this for free.  But if you want to backtest stocks, you are going to need to purchase data.  

(4) I feel confident that the Wikipedia has the correct current members. I make sure my final list matches the Wikipedia. I'm also very careful to make the changes file `sp500_changes_since_2019.csv` as accurate as possible.

(5) It's generally not the case that there are exactly 500 stocks in the S&P 500. As of 05-05-2021, there are 505. Sometimes there may be a few less than 500 because of the timing of additions/removals to/from the index. There are 497 symbols in the first row.  The first row used to have 487 symbols.  The missing ones were companies lost when the `-YYYYMM` suffixes were stripped: two different companies with the same base ticker were merged into one (e.g. BankAmerica `BAC-199809` and NationsBank `BAC` both in 1996).  Keeping the suffix for those 14 companies (see note 2) brought the low counts in the early years close to 500.

Here are some statistics for all the rows as of 12-04-2026.  
```
count  2734    (number of rows)  
mean   500.87  (number of symbols)  
std    2.43  
min    497  
25%    500  
50%    500  
75%    501  
max    507
```
