---
type: Talk
title: Implementation of Quality Minus Junk
description: "Implementation of the Quality Minus Junk strategy using R, focusing on measuring quality factors and analyzing financial data."
timestamp: "2026-12-28T00:00:00Z"
year: 2015
date: ~
speaker: Anthoney Tsou
speaker_slug: anthoney_tsou
talk_type: Lightning
time_slot: ~
file_format: html
file_url: "https://web.archive.org/web/20230924165727/http://past.rinfinance.com/agenda/2015/talk/AnthoneyTsou.html"
file_local: "./_cache/files/2015/2015__anthoney_tsou.html"
slug: 2015__anthoney_tsou
status: archived
tags: [osqf, 2015, anthoney_tsou]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Implementation of Quality Minus Junk

_2015 · Anthoney Tsou_

**Headline:** Implementation of the Quality Minus Junk strategy using R, focusing on measuring quality factors and analyzing financial data.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20230924165727/http://past.rinfinance.com/agenda/2015/talk/AnthoneyTsou.html>
- Local: `./_cache/files/2015/2015__anthoney_tsou.html`
- Talk type: Lightning

## Topics
- Quality Minus Junk strategy
- financial data analysis
- R programming
- factor measurement
- portfolio construction

## Methods
- P/B ratio formula
- dplyr data manipulation
- filter_companies() function
- get_info() and tidyinfo() functions

## Datasets used
- quality dataset
- financials dataset
- companies dataset

## Code & tools
- qmj R package
- `dplyr`
- filter()
- get_info()
- tidyinfo()
- tidy_prices()
- `devtools`
- install_github()

## Key findings
- Quality is measured using profitability, growth, safety, and payouts metrics  
  > How is Quality Measured? $\frac{P}{B} = \frac{\text{profitability} * \text{payouts}}{\text{required return} - \text{growth}}$
- The Quality Minus Junk strategy achieves high risk-adjusted returns  
  > Results in high risk-adjusted returns
- ANGI's financials show negative net income and fluctuating growth metrics  
  > angi_financials[keep_fin]  year     NI  GPROF     TA
1 2011 -49.04  73.63 111.40
- Companies with excessively high singular components are filtered out  
  > Filtering Companies with Excessively High Singular Components

## Applications
- portfolio management
- factor investing
- financial data analysis

## References cited
- ?companies
- ?get_info
- help(package="qmj")

## See also
- [`years/2015.md`](../wiki/years/2015.md)
- [`speakers/anthoney_tsou.md`](../wiki/speakers/anthoney_tsou.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202015__anthoney_tsou&talk=2015__anthoney_tsou).

