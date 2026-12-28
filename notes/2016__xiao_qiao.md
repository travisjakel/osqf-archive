---
type: Talk
title: "A Practitioner's Defense of Return Predictability"
description: The talk presents evidence that return predictability can be leveraged for profitable market-timing strategies despite academic skepticism.
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Xiao Qiao
speaker_slug: xiao_qiao
talk_type: Talk
time_slot: "11:45 - 12:05"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/XiaoQiao.pdf"
file_local: "./_cache/files/2016/2016__xiao_qiao.pdf"
slug: 2016__xiao_qiao
status: archived
tags: [osqf, 2016, xiao_qiao, return_predictability]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# A Practitioner's Defense of Return Predictability

_2016 · Xiao Qiao (University of Chicago Booth School of Business)_

**Headline:** The talk presents evidence that return predictability can be leveraged for profitable market-timing strategies despite academic skepticism.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/XiaoQiao.pdf>
- Local: `./_cache/files/2016/2016__xiao_qiao.pdf`
- Talk type: Talk
- Time slot: 11:45 - 12:05

## Topics
- return predictability
- equity premium forecasting
- market-timing strategies
- econometric modeling

## Methods
- correlation screening
- rolling window forecasts
- backtesting
- Kitchen Sink (KS) model
- Correlation Screening (CS)
- Real-Time Correlation Screening (RTCS)

## Datasets used
- Bloomberg
- Federal Reserve Bank of St. Louis
- U.S. Census Bureau
- Rapach, Ringgenberg, and Zhou (2015) short interest data

## Code & tools
*(none extracted)*

## Key findings
- A market-timing strategy using 20 predictors achieved 12% annual returns (2001-2015) with a Sharpe ratio of 0.85.  
  > Backtest shows 12% annual returns in 2001-2015, twice as high as buy-and-hold... Sharpe ratio of 0.85, four times that of buy-and-hold
- Correlation screening improved strategy performance by selecting variables with >10% correlation to future returns.  
  > Correlation Screening (CS): Include a predictor only if its correlation with 130-day future market returns exceed 10%
- Real-time correlation screening (RTCS) replicated results without look-ahead bias by including variables as discovered in literature.  
  > Eliminate look-ahead bias by including variables as they are discovered in the literature, get same results

## Applications
- market-timing strategies
- asset allocation

## References cited
- Fama and French (1988)
- Campbell and Shiller (1988a, 1988b)
- Cochrane (2008)

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/xiao_qiao.md`](../wiki/speakers/xiao_qiao.md)
- [`topics/return_predictability.md`](../wiki/topics/return_predictability.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__xiao_qiao&talk=2016__xiao_qiao).

