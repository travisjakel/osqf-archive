---
type: Talk
title: fPortfolio 4.0 or the Rmetrics Reloaded
description: "The fPortfolio package in R offers tools for portfolio optimization, leveraging ROI infrastructure for solving complex financial problems."
timestamp: "2026-12-28T00:00:00Z"
year: 2023
date: ~
speaker: Stefan Theußl
speaker_slug: stefan_theussl
talk_type: Talk
time_slot: "09:40 - 10:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/StefanTheussl.pdf"
file_local: "./_cache/files/2023/2023__stefan_theussl.pdf"
slug: 2023__stefan_theussl
status: archived
tags: [osqf, 2023, stefan_theussl, portfolio_optimization, mean_variance_portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# fPortfolio 4.0 or the Rmetrics Reloaded

_2023 · Stefan Theußl (Raiffeisen Bank International AG)_

**Headline:** The fPortfolio package in R offers tools for portfolio optimization, leveraging ROI infrastructure for solving complex financial problems.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/StefanTheussl.pdf>
- Local: `./_cache/files/2023/2023__stefan_theussl.pdf`
- Talk type: Talk
- Time slot: 09:40 - 10:00

## Topics
- portfolio optimization
- Rmetrics package development
- ROI optimization infrastructure
- financial modeling in R

## Methods
- Mean-Variance Portfolio Optimization
- quadratic programming
- Black-Litterman model
- ROI solver integration

## Datasets used
- LPP2005.RET

## Code & tools
- `fPortfolio`
- `ROI`
- `CPLEX`
- `quadprog`
- `Sweave`
- `Shiny`

## Key findings
- fPortfolio relies on four pillars: input definition, optimization, reporting, and performance analysis.  
  > According to Würtz et al. (2015), package fPortfolio relies on four pillars:
- ROI interfaces with multiple solvers including CPLEX and quadprog for portfolio optimization.  
  > Package ROI (Theußl et al. 2023) readily interfaces many solvers
- The package supports tactical reallocation using forecasts and Black-Litterman model.  
  > Apply model by Black and Litterman (1992)

## Applications
- portfolio optimization for financial institutions
- risk management
- asset allocation

## References cited
- Black F, Litterman R (1992). 'Global Portfolio Optimization.'
- Boyd S, Vandenberghe L (2004). Convex Optimization.
- Markowitz H (1952). 'Portfolio Selection.'

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Global Portfolio Optimization. Fischer Black, Robert Litterman (1992), *Financial Analysts Journal*. <https://doi.org/10.2469/faj.v48.n5.28>
- Convex Optimization. Stephen Boyd, Lieven Vandenberghe (2004). <https://doi.org/10.1017/cbo9780511804441> (free copy: <https://doi.org/10.17023/etpt-7q23>)
- Portfolio Selection. Harry Markowitz (1952), *The Journal of Finance*. <https://doi.org/10.2307/2975974>
- PORTFOLIO SELECTION\*. Harry Markowitz (1952), *The Journal of Finance*. <https://doi.org/10.1111/j.1540-6261.1952.tb01525.x>
- ROI: An Extensible R Optimization Infrastructure. Stefan Theußl, Florian Schwendinger, Kurt Hornik (2020), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v094.i15> (free copy: <https://www.jstatsoft.org/index.php/jss/article/download/v094i15/v94i15.pdf>)

## See also
- [`years/2023.md`](../wiki/years/2023.md)
- [`speakers/stefan_theussl.md`](../wiki/speakers/stefan_theussl.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)
- [`methods/mean_variance_portfolio_optimization.md`](../wiki/methods/mean_variance_portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202023__stefan_theussl&talk=2023__stefan_theussl).

