# Where Wikipedia differs from S&P's index announcements

This repo uses two Wikipedia pages: [List of S&P 500 companies](https://en.wikipedia.org/wiki/List_of_S%26P_500_companies), which gives the current constituents, and [Historical components of the S&P 500](https://en.wikipedia.org/wiki/Historical_components_of_the_S%26P_500), which gives the change log. The dates in `sp500_changes.csv` are effective dates, checked against S&P Dow Jones Indices press releases. Where Wikipedia disagrees with those releases, this file records it, so that no one later "corrects" the data back to Wikipedia.

The comparison was made against revision [1391748949](https://en.wikipedia.org/w/index.php?title=Historical_components_of_the_S%26P_500&oldid=1391748949) of the change log (2026-12-15). Wikipedia can be edited at any time, so an entry here may have been fixed since then.

## Wrong dates

Rows confirmed by a dated source. The changes file uses the correct date.

| Change | Wikipedia | Correct | Source |
|---|---|---|---|
| Brighthouse Financial (BHF) added | 2017-08-08 | 2017-08-07 | [S&P, 2017-07-31](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/560953_spinmetnoganfcn546.pdf): BHF added before the open on August 7; AutoNation (AN) removed a day later, on August 8 |
| WellCare (WCG) replaces XL Group (XL) | 2018-09-14 | 2018-09-17 | [S&P, 2018-09-11](https://press.spglobal.com/2018-09-11-WellCare-Health-Plans-Set-to-Join-S-P-500-HealthEquity-to-Join-S-P-MidCap-400-Laredo-Petroleum-to-Join-S-P-SmallCap-600): "effective prior to the open of trading on Monday, September 17" |
| Okta (OKTA) replaces Kenvue (KVUE) | 2026-10-30 | 2026-11-04 | [S&P, 2026-10-30](https://press.spglobal.com/2026-10-30-Okta-Set-to-Join-S-P-500-Others-to-Join-S-P-MidCap-400-and-S-P-SmallCap-600): effective before the open on Wednesday, November 4. Wikipedia gives the announcement date |
| Airgas (ARG) replaces Cooper Industries (CBE) | 2009-09-28 | after the close on 2009-09-08 (first trading day as a member: 2009-09-09) | [Airgas](https://airgasspecialtyproducts.com/airgas-added-to-sp-500-index/); the original list agrees |

## Dates that look like announcement dates

For these changes, Wikipedia's date is the publication date of the newspaper article it cites, and the article announces a change still to come. The original list (Clenow) shows later dates. No S&P release has been found to confirm the exact dates, so the original's dates are kept.

| Change | Wikipedia | Original list (first day as member / first day out) | Wikipedia's source |
|---|---|---|---|
| Carnival (CCL) replaces General Re (GRN) | 1998-12-11 | 1998-12-22 | [LA Times, 1998-12-11](https://www.latimes.com/archives/la-xpm-1998-dec-11-fi-52806-story.html) |
| Firstar (FSR) replaces Amoco (AN); Compuware (CPWR) replaces SunAmerica (SAI) | 1998-12-11 | 1999-01-04 | same |
| Intuit, Symbol Technologies, Allegheny Energy and Ambac replace Bethlehem Steel, Owens-Illinois, W. R. Grace and Crown Cork & Seal | 2000-12-05 | 2000-12-11 | [New York Times, 2000-12-05](https://www.nytimes.com/2000/12/05/business/s-p-eliminates-4-old-line-stocks-from-its-500-index.html) |

## Wrong or anachronistic tickers

Wikipedia sometimes gives a ticker the company did not trade under on that date.

| Change | Wikipedia | Ticker on that date | Source |
|---|---|---|---|
| Baker Hughes combines with GE Oil & Gas (2017) | adds **BKR** on 2017-07-07 | **BHGE**. The company traded as BHGE from 2017-07-05 and became BKR only on 2019-10-18. BHI last traded on 2017-07-03. No S&P release for the 2017 change has been found, so the changes file dates the switch by trading: BHI → BHGE on 2017-07-05 | [GE, 2017-07-03](https://www.ge.com/news/press-releases/ge-announces-completion-ge-oil-gas-and-baker-hughes-merger) |
| Fortune Brands moves to the S&P MidCap 400 (2022) | removes **FBHS** on 2022-12-19 | **FBIN**. The company was renamed Fortune Brands Innovations and traded as FBIN from 2022-12-15. S&P's release, dated before the rename, uses FBHS | [S&P, 2022-12-12](https://press.spglobal.com/2022-12-12-First-Solar-Set-to-Join-S-P-500-Fortune-Brands-Innovations-to-Join-S-P-MidCap-400-MasterBrand-to-Join-S-P-SmallCap-600) |

## Missing from the change log

- **Ticker renames.** The change log leaves out most symbol changes of companies already in the index, for example PCLN → BKNG (2018), FB → META (2022) and EQR → VMRK (2026). `sp500_changes.csv` records each one as a remove plus an add on the first day the new ticker traded (`reason` = `rename`). The 2017 and 2018 rename rows each cite a source; most of the earlier hand-entered renames from 2019 on don't have one yet.
- **Praxair → Linde (2018).** Praxair (PX) stopped trading at the close on 2018-10-30, and Linde plc (LIN) succeeded it. The change log has no entry. The changes file removes PX on 2018-10-31 and adds LIN on 2018-11-06, the date the original list shows. S&P's own effective date for Linde has not been confirmed.

## Date convention, not errors

Before about 2016, S&P announcements said a change took effect "after the close of trading on D". Wikipedia records D. This repo records the first trading day as a member, usually D plus one trading day. About 116 changes before 2016 therefore show one trading day earlier on Wikipedia than in this repo. A sample of 24 announcements all matched the repo's convention. From about 2016, S&P says "effective prior to the open on D", and the two agree.

The constituents page ("List of S&P 500 companies") is updated by editors, sometimes a day before or after the effective date. For example, CBOE replacing PBI shows a day early. A revision dated near a change shouldn't be relied on for that day's membership.

## Open

- **Fannie Mae and Freddie Mac (September 2008).** Wikipedia removes both on 2008-09-12, replaced by Salesforce (CRM) and Fastenal (FAST). The original removes both on 2008-09-11 and adds CRM and FAST on 2008-09-15. [InformationWeek, 2008-09-10](https://www.informationweek.com/software-services/salesforce-com-to-replace-freddie-mac-on-s-amp-p-500) says Freddie Mac goes out and CRM comes in after the close on Wednesday 09-10, while Fannie Mae goes out and FAST comes in after the close on Friday 09-12. That is a single source, so nothing has been changed.
