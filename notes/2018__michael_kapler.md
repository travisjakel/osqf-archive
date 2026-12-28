---
type: Talk
title: Interactively Exploring Seasonality Patterns in R
description: This talk demonstrates how to use R and the RTSViz package for interactive seasonality pattern analysis in financial and non-financial time series data.
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Michael Kapler
speaker_slug: michael_kapler
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/MichaelKapler.pdf"
file_local: "./_cache/files/2018/2018__michael_kapler.pdf"
slug: 2018__michael_kapler
status: archived
tags: [osqf, 2018, michael_kapler, seasonality_analysis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Interactively Exploring Seasonality Patterns in R

_2018 · Michael Kapler_

**Headline:** This talk demonstrates how to use R and the RTSViz package for interactive seasonality pattern analysis in financial and non-financial time series data.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/MichaelKapler.pdf>
- Local: `./_cache/files/2018/2018__michael_kapler.pdf`
- Talk type: Lightning

## Topics
- seasonality analysis
- R package development
- financial time series visualization
- adaptive allocation strategies

## Methods
- time series visualization
- seasonality pattern detection
- quantile analysis

## Datasets used
- BTC-USD daily 2010-2017
- SPY daily 2000-2018
- IEF daily 2002-2017

## Code & tools
- `RTSViz`
- remotes::install_bitbucket('rtsvizteam/rtsviz')

## Key findings
- Cryptocurrency seasonality patterns show significant variation across months (e.g., BTC-USD November 2010-2017 had 0.5% average returns)  
  > BTC-USD Avg Nov 2010 - 2017 | BTC-USD Avg Nov 2017 | Top 25% / Bot 25%
- SPY shows consistent positive seasonality in January (avg 0.7% in Jan 2000-2018)  
  > SPY Avg Jan 2000 - 2018 | SPY Jan 2018 | Top 25% / Bot 25%
- Avoiding spring/summer months can reduce drawdowns in adaptive allocation strategies  
  > Avoid spring and summer to reduce drawdowns.

## Applications
- financial backtesting
- adaptive allocation strategy optimization
- holiday market analysis

## References cited
- Morgan Stanley holiday trading strategy
- Google Trends for knee injuries analysis
- Market Timing - Adaptive Allocation

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/michael_kapler.md`](../wiki/speakers/michael_kapler.md)
- [`topics/seasonality_analysis.md`](../wiki/topics/seasonality_analysis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__michael_kapler&talk=2018__michael_kapler).

