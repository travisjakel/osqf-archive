---
type: Talk
title: xts/quantmod
description: Leveraging R with xts and quantmod for quantitative trading
timestamp: "2026-12-28T00:00:00Z"
year: 2009
date: ~
speaker: Jeffrey Ryan
speaker_slug: jeffrey_ryan
talk_type: ~
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2009/xts_quantmod_workshop.pdf"
file_local: "./_cache/files/2009/2009__xts_and_quantmod.pdf"
slug: 2009__xts_and_quantmod
status: archived
tags: [osqf, 2009, jeffrey_ryan]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# xts/quantmod

_2009 · Jeffrey Ryan (Insight Algo)_

**Headline:** Leveraging R with xts and quantmod for quantitative trading

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2009/xts_quantmod_workshop.pdf>
- Local: `./_cache/files/2009/2009__xts_and_quantmod.pdf`

## Topics
- time series management
- quantitative trading tools

## Methods
- binary search algorithm for subsetting
- ISO 8601 time-based indexing
- C-level optimization for merge operations

## Datasets used
*(none extracted)*

## Code & tools
- `xts`
- `quantmod`
- `zoo`
- `data.table`
- `POSIXct`
- R

## Key findings
- xts uses binary search for fast subsetting (0.006 sec for 10M observations)  
  > > system.time(x10m['20090323'])
user  system elapsed
0.006   0.001   0.006
- xts stores indexes as POSIX time for consistent behavior  
  > Internally all index values are represented in POSIX time (seconds since the epoch)
- quantmod's getSymbols supports multiple data sources including Yahoo, Oanda, and FRED  
  > getSymbols("USD/EUR", src="oanda")

## Applications
- quantitative modeling
- financial data analysis
- trading strategy development

## References cited
*(none extracted)*

## See also
- [`years/2009.md`](../wiki/years/2009.md)
- [`speakers/jeffrey_ryan.md`](../wiki/speakers/jeffrey_ryan.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202009__xts_and_quantmod&talk=2009__xts_and_quantmod).

