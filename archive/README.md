# Archive

These two files were used to build `inputs/sp500_start.csv`, the list of S&P 500 constituents on 1996-01-02 that the membership history starts from. No notebook reads them now. They are kept as the source of that list and as the evidence for its tickers.

## `S&P 500 Historical Components & Changes.csv`

The original 1996–2019 membership list, downloaded with Andreas Clenow's book *Trading Evolved*. It has one row per date (`date,tickers`), each giving the full membership on that date. It has never been modified.

Its tickers are Norgate-style, not the tickers that traded on each day:

- Each company's history is filed under its later ticker. For example, Hewlett-Packard is HPQ in 1996, though it traded as HWP until 2002.
- Delisted companies carry a `-YYYYMM` suffix, as in `TMC-200006`.

This repository once cleaned this file and used it directly for 1996–2019. That history has since been rebuilt year by year in `inputs/sp500_changes.csv`, which uses the tickers that traded on each day. The rebuild used only the file's first row, 1996-01-02, as the source for `inputs/sp500_start.csv`.

## `sp500_start_tickers.csv`

The start map. Each row translates a Norgate-style name from the original's first row into the ticker that company traded under on 1996-01-02. For example, `JPM` becomes `CHL`, because Chemical Banking traded as CHL until it took Chase Manhattan's CMB ticker in 1996. Columns: `norgate,ticker,company,note,source`. The note explains each translation, and the source links to a filing or press release that confirms it.

The tickers in `inputs/sp500_start.csv` are the original's first row after these steps:

1. The `-YYYYMM` suffix was stripped from each name, except for sixteen names that share a base ticker with a different company. Those kept their suffix for now, so that the two companies weren't merged into one (for example, BankAmerica `BAC-199809` and NationsBank `BAC`).
2. Duplicates were removed, which merged Times Mirror's TMC and TMC.A into one entry.
3. Each name was translated through this map into the ticker the company traded under on 1996-01-02. This step removed the remaining suffixes: BankAmerica `BAC-199809` became `BAC`, and NationsBank `BAC` became `NB`.
4. Two members that the original leaves out were added: Dial Corp (`DL`), which left the index on 1996-08-16 when it spun off its consumer products business and renamed itself Viad, and Marriott International (`MAR`), which stayed in the index through its 1998 spin-off. Each of the original's unbalanced dates, 1996-08-16 (two additions, one removal) and 1998-05-21 (an addition with no removal), points to one of them. The Dial row in `inputs/sp500_changes.csv` gives the details.

Some rows in the map translate names that are not in the 1996-01-02 row. They were added when the conversion started from later years, and they are kept because their notes and sources record when each company's ticker changed.
