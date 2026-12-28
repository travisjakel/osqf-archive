---
type: Talk
title: Equity Factor Portfolio Case Study
description: Case study on constructing a multi-factor equity portfolio using academic factors and comparing single-factor index performance.
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Eric Glass
speaker_slug: eric_glass
talk_type: Talk
time_slot: "10:30 - 10:50"
file_format: html
file_url: "https://web.archive.org/web/20170606000939/http://past.rinfinance.com/agenda/2017/talk/EricGlass.html"
file_local: "./_cache/files/2017/2017__eric_glass.html"
slug: 2017__eric_glass
status: archived
tags: [osqf, 2017, eric_glass]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Equity Factor Portfolio Case Study

_2017 · Eric Glass_

**Headline:** Case study on constructing a multi-factor equity portfolio using academic factors and comparing single-factor index performance.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20170606000939/http://past.rinfinance.com/agenda/2017/talk/EricGlass.html>
- Local: `./_cache/files/2017/2017__eric_glass.html`
- Talk type: Talk
- Time slot: 10:30 - 10:50

## Topics
- equity factor portfolios
- portfolio optimization
- risk management
- performance analysis

## Methods
- PortfolioAnalytics R package
- CRRA utility function
- Monte Carlo simulations
- random portfolio generation

## Datasets used
- historical daily total return data 2002-06-24 through 2016-09-30

## Code & tools
- `PortfolioAnalytics`
- `optimize.portfolio.rebalancing`
- `simulate.portfolio`

## Key findings
- Single-factor indexes show significant performance variation  
  > Single-Factor Indexes Are Not Equal
- Volatility factor index achieved highest Sharpe ratio (0.7586)  
  > Volatility...0.7586
- CRRA optimization outperformed equal-weighted portfolios  
  > crra.4f...0.5413
- Six-factor portfolios showed marginal improvement over four-factor  
  > crra.6f...0.5815

## Applications
- portfolio construction
- risk management
- asset allocation

## References cited
- Boudt, Lu, and Peeters (2015)
- Harvey, Liu, and Zhu (2015)
- Martellini and Ziemann (2010)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Higher order comoments of multifactor models and asset allocation. Kris Boudt, Wanbo Lu, Benedict Peeters (2015), *Finance Research Letters*. <https://doi.org/10.1016/j.frl.2014.12.008> (free copy: <https://doi.org/10.2139/ssrn.2409603>)
- … and the Cross-Section of Expected Returns. Campbell R. Harvey, Yan Liu, Heqing Zhu (2015), *Review of Financial Studies*. <https://doi.org/10.1093/rfs/hhv059> (free copy: <https://doi.org/10.2139/ssrn.2249314>)
- Improved Estimates of Higher-Order Comoments and Implications for Portfolio Selection. Lionel Martellini, Volker Ziemann (2009), *Review of Financial Studies*. <https://doi.org/10.1093/rfs/hhp099>

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/eric_glass.md`](../wiki/speakers/eric_glass.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=25% (1/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__eric_glass&talk=2017__eric_glass).

