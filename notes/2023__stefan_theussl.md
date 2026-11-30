---
type: Talk
title: fPortfolio 4.0 or the Rmetrics Reloaded
description: "The fPortfolio package in R offers tools for portfolio optimization, leveraging ROI infrastructure for solving complex financial problems."
timestamp: "2026-11-10T00:00:00Z"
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
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-11-10T19:30:53Z }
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

## See also
- [`years/2023.md`](../years/2023.md)
- [`speakers/stefan_theussl.md`](../speakers/stefan_theussl.md)
- [`topics/portfolio_optimization.md`](../topics/portfolio_optimization.md)
- [`methods/mean_variance_portfolio_optimization.md`](../methods/mean_variance_portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

