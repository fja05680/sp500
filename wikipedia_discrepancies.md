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
| Fortune Brands Home & Security (FBHS) replaces Cablevision (CVC) | 2016-06-22 | after the close on 2016-06-23 (first trading day as a member: 2016-06-24) | [S&P, 2016-06-21](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/364753_cablehorse45mi.pdf) |
| CSRA (CSRA) added on its spin-off from Computer Sciences | 2015-12-01 | after the close on 2015-11-27 (first trading day as a member: 2015-11-30). Computer Sciences (CSC) left a day later, on 2015-12-01 | [S&P, 2015-11-23](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/265783_csracscspinzeropsem645.pdf) |
| United Rentals (URI) and Universal Health Services (UHS) replace Peabody Energy (BTU) and Graham Holdings (GHC) | 2014-09-20 (a Saturday) | after the close on 2014-09-19 (first trading day as a member: 2014-09-22) | [S&P, 2014-09-12](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/110952_fall4cgnx6wabc5uhs4btu5uri4ghc.pdf) |
| Phillips 66 (PSX) replaces Supervalu (SVU) | 2012-04-23 | after the close on 2012-04-30 (first trading day as a member: 2012-05-01). Wikipedia gives the announcement date | [S&P, 2012-04-23](https://press.spglobal.com/2012-04-23-S-P-Indices-Announces-Changes-to-U-S-Indices) |
| Kinder Morgan (KMI) replaces El Paso (EP) | 2012-05-17 | after the close on 2012-05-24 (first trading day as a member: 2012-05-25). Wikipedia gives the announcement date | [S&P, 2012-05-17](https://press.spglobal.com/2012-05-17-S-P-Indices-Announces-Change-to-U-S-Index) |
| Alexion (ALXN) replaces Motorola Mobility (MMI) | 2012-05-21 | after the close on 2012-05-24 (first trading day as a member: 2012-05-25). Wikipedia gives the announcement date | [S&P, 2012-05-21](https://press.spglobal.com/2012-05-21-S-P-Indices-Announces-Change-to-U-S-Index) |
| PetSmart (PETM) replaces Sunoco (SUN) | 2012-10-10 | after the close on 2012-10-04 (first trading day as a member: 2012-10-05) | [S&P, 2012-10-01](https://press.spglobal.com/2012-10-01-PetSmart-Set-to-Join-the-S-P-500-Cabelas-to-Join-the-S-P-MidCap-400-and-Acorda-Therapeutics-to-be-Added-to-the-S-P-SmallCap-600) |
| Airgas (ARG) replaces Cooper Industries (CBE) | 2009-09-28 | after the close on 2009-09-08 (first trading day as a member: 2009-09-09) | [Airgas](https://airgasspecialtyproducts.com/airgas-added-to-sp-500-index/); the original list agrees |

## Dates that look like announcement dates

For these changes, Wikipedia's date appears to be the day the change was announced: for the 1998 and 2000 rows it is the publication date of the newspaper article Wikipedia cites, which announces a change still to come, and for Cooper Industries the news report shows S&P announcing the change on or after that date. The original list (Clenow) shows later dates. No S&P release has been found to confirm the exact dates, so the original's dates are kept.

| Change | Wikipedia | Original list (first day as member / first day out) | Wikipedia's source |
|---|---|---|---|
| Carnival (CCL) replaces General Re (GRN) | 1998-12-11 | 1998-12-22 | [LA Times, 1998-12-11](https://www.latimes.com/archives/la-xpm-1998-dec-11-fi-52806-story.html) |
| Firstar (FSR) replaces Amoco (AN); Compuware (CPWR) replaces SunAmerica (SAI) | 1998-12-11 | 1999-01-04 | same |
| Cooper Industries (CBE) replaces Janus Capital (JNS) | 2011-11-18 | 2011-11-23 | AP via [EdisonReport, 2011-11-22](https://edisonreport.com/2011/11/22/cooper-added-to-sp-500/): Cooper's shares rose on Monday 11-21 after S&P said it *would* add the company |
| Intuit, Symbol Technologies, Allegheny Energy and Ambac replace Bethlehem Steel, Owens-Illinois, W. R. Grace and Crown Cork & Seal | 2000-12-05 | 2000-12-11 | [New York Times, 2000-12-05](https://www.nytimes.com/2000/12/05/business/s-p-eliminates-4-old-line-stocks-from-its-500-index.html) |

## Wrong company removed

Twice in 2016, an S&P 500 company acquired another member and then took the target's name and ticker. Wikipedia removes the acquirer, but S&P removed the target. The acquirer stayed in the index under the target's old ticker.

| Change | Wikipedia | What happened | Source |
|---|---|---|---|
| Extra Space Storage (EXR) added, 2016-01-19 | removes ACE | S&P removed The Chubb Corporation (CB). ACE, which had acquired it, stayed and traded as CB from 2016-01-15 | [S&P, 2016-01-13](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/290355_chubbaceextraspacement5546epr.pdf), [Chubb, 2016-01-14](https://news.chubb.com/2016-01-14-ACE-Completes-Acquisition-of-Chubb-Adopts-Chubb-Name-and-Launches-New-Chubb-Brand) |
| Mettler-Toledo (MTD) added, 2016-09-06 | removes TYC | S&P removed Johnson Controls Inc. (JCI). Tyco, which had acquired it, stayed and traded as JCI from 2016-09-06 | [S&P](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/393354_mtdmpwrwcicnls5466.pdf), [Tyco 8-K](https://www.sec.gov/Archives/edgar/data/0000833444/000110465916143068/a16-17941_18k.htm) |

## Wrong or anachronistic tickers

Wikipedia sometimes gives a ticker the company did not trade under on that date.

| Change | Wikipedia | Ticker on that date | Source |
|---|---|---|---|
| Baker Hughes combines with GE Oil & Gas (2017) | adds **BKR** on 2017-07-07 | **BHGE**. The company traded as BHGE from 2017-07-05 and became BKR only on 2019-10-18. BHI last traded on 2017-07-03. No S&P release for the 2017 change has been found, so the changes file dates the switch by trading: BHI → BHGE on 2017-07-05 | [GE, 2017-07-03](https://www.ge.com/news/press-releases/ge-announces-completion-ge-oil-gas-and-baker-hughes-merger) |
| News Corporation splits (2013) | adds **NWSA** on 2013-07-01, named "21st Century Fox", in place of Apollo Group | **NWSA** was the new News Corp, the spin-off. The old News Corporation, already in the index, renamed itself Twenty-First Century Fox and traded as **FOXA** from 2013-07-01; S&P kept it and added the new News Corp in place of Apollo | [S&P, 2013-06-20](https://www.spice-indices.com/idpfiles/spice-assets/resources/public/documents/12413_spinnewsrodt54.pdf), [21st Century Fox, 2013-07-01](https://announcements.asx.com.au/asxpdf/20130701/pdf/42gs20qmq2ywvt.pdf) |
| ACE Limited replaces Millipore (2010) | adds **CB** "Chubb" on 2010-07-14 | **ACE**. ACE Limited traded as ACE until 2016-01-14; it took the Chubb name and the CB ticker only after acquiring The Chubb Corporation, which was itself an S&P 500 member as CB in 2010 | [S&P, 2010-07-08](https://insurancenewsnet.com/oarticle/Standard-Poors-Announces-Change-to-US-Index-a-205945) |
| AGL Resources replaces Nicor (2011) | adds **GAS** on 2011-12-12, saying AGL kept the GAS ticker | **AGL**. AGL Resources joined after the close on 2011-12-12 (first day 12-13) still trading as AGL; it took Nicor's GAS ticker only on 2011-12-16 | [AGL Resources, 2011-12-09](https://www.sec.gov/Archives/edgar/data/0001004155/000100415511000275/exhibit_99-1.htm) |
| Fortune Brands moves to the S&P MidCap 400 (2022) | removes **FBHS** on 2022-12-19 | **FBIN**. The company was renamed Fortune Brands Innovations and traded as FBIN from 2022-12-15. S&P's release, dated before the rename, uses FBHS | [S&P, 2022-12-12](https://press.spglobal.com/2022-12-12-First-Solar-Set-to-Join-S-P-500-Fortune-Brands-Innovations-to-Join-S-P-MidCap-400-MasterBrand-to-Join-S-P-SmallCap-600) |

## Missing from the change log

- **Ticker renames.** The change log leaves out most symbol changes of companies already in the index, for example PCLN → BKNG (2018), FB → META (2022) and EQR → VMRK (2026). `sp500_changes.csv` records each one as a remove plus an add on the first day the new ticker traded (`reason` = `rename`). The 2010–2018 rename rows each cite a source; most of the hand-entered renames from 2019 on don't have one yet.
- **Four Corners Property Trust (2015).** Spun off from Darden Restaurants, FCPT was in the S&P 500 for one day on a zero-price basis: added after the close on 2015-11-09 and removed after the close on 2015-11-10 ([S&P, 2015-11-02](https://press.spglobal.com/2015-11-02-Four-Corners-Property-Trust-Set-to-Join-the-S-P-SmallCap-600)). The change log has no entry. The original list keeps it until 2015-11-17.
- **Five changes in early 2010.** The change log has no entry for any of these: NRG Energy (NRG) replaces Sun Microsystems (JAVA) after the close on 2010-01-28 ([S&P, 2010-01-21](https://hartfordbusiness.com/article/nrg-to-replace-sun-micro-in-sp-500/), date to be announced; dated by volume and [WRDS](https://wrds-www.wharton.upenn.edu/classroom/sp500-introduction/over-time/)); Urban Outfitters (URBN) replaces Affiliated Computer Services (ACS) after the close on 2010-02-05 ([S&P, 2010-01-29](https://prnewswire.com/news-releases/standard--poors-announces-change-to-us-indices-83072882.html), date to be announced; dated by volume and WRDS); Berkshire Hathaway (BRK.B) replaces Burlington Northern Santa Fe (BNI) after the close on 2010-02-12 ([S&P, 2010-01-26](https://prnewswire.com/news-releases/standard--poors-announces-changes-to-us-indices-82725322.html), [CNBC, 2010-02-12](https://www.cnbc.com/2010/02/12/berkshire-hathaway-goes-into-sp-500-with-trading-surge-at-the-close.html)); Discovery Communications (DISCA) replaces Pepsi Bottling Group (PBG) after the close on 2010-02-26 ([S&P, 2010-02-16](https://prnewswire.com/news-releases/standard--poors-announces-change-to-us-indices-84516277.html), date to be announced; WRDS); ONEOK (OKE) replaces Black & Decker (BDK) after the close on 2010-03-12 ([S&P, 2010-03-03](https://prnewswire.com/news-releases/standard--poors-announces-changes-to-us-indices-86278127.html)).
- **Noble Corp. replaces QLogic (2011).** Noble (NE) replaced QLogic (QLGC) after the close on 2011-01-14 (first trading day as a member: 2011-01-18) ([S&P, 2011-01-11](https://prnewswire.com/news-releases/standard--poors-announces-changes-to-us-indices-113309334.html)). The change log has no entry.
- **WPX Energy replaces Compuware (2012).** Williams spun off WPX Energy, which replaced Compuware after the close on 2011-12-30 (first trading day as a member: 2012-01-03) ([S&P, 2011-12-22](https://www.prnewswire.com/news-releases/sp-indices-announces-changes-to-us-indices-136108648.html)). The change log has no entry.
- **Praxair → Linde (2018).** Praxair (PX) stopped trading at the close on 2018-10-30, and Linde plc (LIN) succeeded it. The change log has no entry. The changes file removes PX on 2018-10-31 and adds LIN on 2018-11-06, the date the original list shows. S&P's own effective date for Linde has not been confirmed.

## Date convention, not errors

Until early 2017, S&P announcements said a change took effect "after the close of trading on D". Wikipedia records D. This repo records the first trading day as a member, usually D plus one trading day. About 116 changes before 2016 therefore show one trading day earlier on Wikipedia than in this repo. A sample of 24 announcements all matched the repo's convention. From about February 2017, S&P says "effective prior to the open on D", and the two agree.

The constituents page ("List of S&P 500 companies") is updated by editors, sometimes a day before or after the effective date. For example, CBOE replacing PBI shows a day early. A revision dated near a change shouldn't be relied on for that day's membership.

## Open

- **Fannie Mae and Freddie Mac (September 2008).** Wikipedia removes both on 2008-09-12, replaced by Salesforce (CRM) and Fastenal (FAST). The original removes both on 2008-09-11 and adds CRM and FAST on 2008-09-15. [InformationWeek, 2008-09-10](https://www.informationweek.com/software-services/salesforce-com-to-replace-freddie-mac-on-s-amp-p-500) says Freddie Mac goes out and CRM comes in after the close on Wednesday 09-10, while Fannie Mae goes out and FAST comes in after the close on Friday 09-12. That is a single source, so nothing has been changed.
- **PVH replaces Big Lots (February 2013).** Wikipedia gives 2013-02-15; the original list gives 2013-02-14 (first trading day as a member). S&P's [2013-02-07 release](https://press.spglobal.com/2013-02-07-PVH-Set-To-Join-S-P-500-Big-Lots-CommVault-Primerica-Set-to-Join-S-P-MidCap-400-Titan-International-to-Join-S-P-SmallCap-600) left the date "to be announced", and PVH completed its Warnaco acquisition on 2013-02-13. No dated S&P notice has been found, but daily volume supports the original: on 2013-02-13 PVH traded 17.4M shares and Big Lots 17.2M, about 14 times their usual 1M each, and both were back near normal on 02-14 and 02-15. Index funds trade at the close of the last day before a change, so the swap was effective after the close on 02-13. Big Lots had no part in the Warnaco deal, so its spike can only be the index change. The original's date is kept.
