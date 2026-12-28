---
type: Talk
title: Complex Portfolio Optimization with Generalized Business Objectives
description: Introduces PortfolioAnalytics R package for complex portfolio optimization with generalized business objectives.
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Carl/Peterson/Boudt
speaker_slug: carl_and_peterson_and_boudt
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Carl%2BPeterson%2BBoudt_Tutorial.pdf"
file_local: "./_cache/files/2010/2010__carl_and_peterson_and_boudt.pdf"
slug: 2010__carl_and_peterson_and_boudt
status: archived
tags: [osqf, 2010, carl_and_peterson_and_boudt, portfolio_optimization, differential_evolution]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:03:07Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Complex Portfolio Optimization with Generalized Business Objectives

_2010 · Carl/Peterson/Boudt_

**Headline:** Introduces PortfolioAnalytics R package for complex portfolio optimization with generalized business objectives.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Carl%2BPeterson%2BBoudt_Tutorial.pdf>
- Local: `./_cache/files/2010/2010__carl_and_peterson_and_boudt.pdf`
- Talk type: Tutorial

## Topics
- portfolio optimization
- business objectives
- R programming
- risk management

## Methods
- Differential Evolution
- Random Portfolios
- CVaR
- risk budgeting

## Datasets used
- indexes (US Stocks, US Bonds, Int'l Stocks, Commodities 10 years monthly returns)

## Code & tools
- `PortfolioAnalytics`
- `PerformanceAnalytics`
- `DEoptim`
- `xts`
- `foreach`

## Key findings
- Traditional quadratic optimization approaches are insufficient for complex real-world investor objectives.  
  > Real investors often have more complex objectives. R contains a multitude of methods for solving optimization problems, most are not specific to finance.
- PortfolioAnalytics enables arbitrary constraints and objectives through R functions.  
  > PortfolioAnalytics focuses on providing numerical solutions for portfolios with complex constraints and objective sets comprised of any R function.
- Random Portfolios method helps visualize optimization search space and edge cases.  
  > Random Portfolio sampling can help provide insight into the goals and constraints of the optimization.
- Equal Risk portfolios balance component risk contributions but may underperform in certain periods.  
  > Equal Risk objective provides a smoother return ... but has a much smaller drawdown when things get ugly.

## Applications
- portfolio optimization
- risk management
- performance evaluation

## References cited
- Portfolio Optimization with R/Rmetrics, by Diethelm Würtz, Yohan Chalabi, William Chen, Andrew Ellis
- Differential Evolution - A Practical Approach to Global Optimization by Price, K.V., Storn, R.M., Lampinen J.A

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Differential Evolution: A Practical Approach to Global Optimization. Kenneth V. Price, Rainer M. Storn, Jouni A. Lampinen (2005). <https://doi.org/10.1007/3-540-31306-0>

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/carl_and_peterson_and_boudt.md`](../wiki/speakers/carl_and_peterson_and_boudt.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)
- [`methods/differential_evolution.md`](../wiki/methods/differential_evolution.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__carl_and_peterson_and_boudt&talk=2010__carl_and_peterson_and_boudt).

