---
type: Talk
title: The obmodeling Package
description: "The obmodeling R package uses xts time series objects to analyze market depth, liquidity, volatility, and order book statistics."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Jeffrey Mazar
speaker_slug: jeffrey_mazar
talk_type: Lightning
time_slot: ~
file_format: html
file_url: "https://web.archive.org/web/20170606001045/http://past.rinfinance.com/agenda/2017/talk/JeffreyMazar.html"
file_local: "./_cache/files/2017/2017__jeffrey_mazar.html"
slug: 2017__jeffrey_mazar
status: archived
tags: [osqf, 2017, jeffrey_mazar]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The obmodeling Package

_2017 · Jeffrey Mazar_

**Headline:** The obmodeling R package uses xts time series objects to analyze market depth, liquidity, volatility, and order book statistics.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20170606001045/http://past.rinfinance.com/agenda/2017/talk/JeffreyMazar.html>
- Local: `./_cache/files/2017/2017__jeffrey_mazar.html`
- Talk type: Lightning

## Topics
- financial market microstructure
- order book analysis
- R package development

## Methods
- effective.spread
- bidask.changes
- market.depth.stats
- trade.imbalance
- vpin

## Datasets used
- ob_quotes.csv (obmodeling package)
- ob_trades.csv (obmodeling package)

## Code & tools
- R
- `obmodeling`
- `GitHub`

## Key findings
- obmodeling uses xts time series objects for market data analysis  
  > obmodeling is an R package which uses xts time series objects to manipulate and analyze
- The package supports Reuters data format for order book data  
  > currently supports Reuters data format, more to come
- Effective spread calculations are stored in the environment  
  > saving the data in the environment ob <- getOB() names(ob$ESH6)

## Applications
- market toxicity measures
- event analysis

## References cited
- Cartea, Jaimungal, and Penalva (2015)
- De Jong and Rindi (2009)
- Easley et al. (1996)
- Cont, Kukanov, and Stoikov (2014)
- Almgren (2012)

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/jeffrey_mazar.md`](../wiki/speakers/jeffrey_mazar.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__jeffrey_mazar&talk=2017__jeffrey_mazar).

