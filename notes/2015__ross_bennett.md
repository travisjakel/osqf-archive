---
type: Talk
title: "PortfolioAnalytics: Advanced Moment Estimation & Optimization"
description: PortfolioAnalytics tutorial on advanced moment estimation and optimization techniques for portfolio management
timestamp: "2026-12-28T00:00:00Z"
year: 2015
date: ~
speaker: Ross Bennett
speaker_slug: ross_bennett
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/workshop/RossBennett.pdf"
file_local: "./_cache/files/2015/2015__ross_bennett.pdf"
slug: 2015__ross_bennett
status: archived
tags: [osqf, 2015, ross_bennett, portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# PortfolioAnalytics: Advanced Moment Estimation & Optimization

_2015 · Ross Bennett_

**Headline:** PortfolioAnalytics tutorial on advanced moment estimation and optimization techniques for portfolio management

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/workshop/RossBennett.pdf>
- Local: `./_cache/files/2015/2015__ross_bennett.pdf`
- Talk type: Tutorial

## Topics
- Portfolio Optimization
- Risk Management
- R Package Development
- Modern Portfolio Theory
- Quantitative Finance

## Methods
- Meucci's Fully Flexible Views
- Almgren-Chriss Portfolios from Sorts
- Shrinkage Estimators
- Factor Model Moment Estimates
- Random Portfolios Algorithm
- Differential Evolution
- Particle Swarm Optimization

## Datasets used
- EDHEC-Risk Alternative Index
- ret.sector

## Code & tools
- `PortfolioAnalytics`
- `DEoptim`
- `pso`
- `GenSA`
- `ROI`
- `PerformanceAnalytics`
- `random_portfolios`
- `meucci.ranking`
- `ac.ranking`

## Key findings
- Sample covariance matrix should not be used for portfolio optimization  
  > "The central message of this paper is that nobody should be using the sample covariance matrix for the purpose of portfolio optimization."
- Random portfolios methods improve optimization robustness  
  > Comparison of Random Portfolio Methods (Interactive!)
- Factor models provide better moment estimates than raw data  
  > Cleaned returns data and factor model moment estimates

## Applications
- Portfolio Optimization
- Risk Budgeting
- Asset Allocation
- Backtesting

## References cited
- Ledoit and Wolf (2003)
- Meucci Fully Flexible Views
- Almgren-Chriss Portfolios from Sorts
- Improved Forecasts of Higher-Order Co-moments
- Higher Order Comoments of Multifactor Models

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Portfolios from Sorts. Neil A. Chriss, Robert Almgren (2005). <https://doi.org/10.2139/ssrn.720041>

## See also
- [`years/2015.md`](../wiki/years/2015.md)
- [`speakers/ross_bennett.md`](../wiki/speakers/ross_bennett.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202015__ross_bennett&talk=2015__ross_bennett).

