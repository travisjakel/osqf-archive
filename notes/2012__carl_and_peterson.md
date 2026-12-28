---
type: Talk
title: Evaluating Strategic Portfolios of Hedge Funds
description: Constructing strategic hedge fund portfolios using optimization techniques and risk management frameworks.
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Carl/Peterson
speaker_slug: carl_and_peterson
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/Carl%2BPeterson.pdf"
file_local: "./_cache/files/2012/2012__carl_and_peterson.pdf"
slug: 2012__carl_and_peterson
status: archived
tags: [osqf, 2012, carl_and_peterson, random_portfolios]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:03:07Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Evaluating Strategic Portfolios of Hedge Funds

_2012 · Carl/Peterson_

**Headline:** Constructing strategic hedge fund portfolios using optimization techniques and risk management frameworks.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/Carl%2BPeterson.pdf>
- Local: `./_cache/files/2012/2012__carl_and_peterson.pdf`
- Talk type: Tutorial

## Topics
- strategic portfolio allocation
- portfolio optimization
- risk management
- hedge fund performance analysis
- quantitative finance

## Methods
- Random Portfolios
- Differential Evolution (DEoptim)
- GARCH models
- Markov-switching models
- Risk Budgeting

## Datasets used
- EDHEC hedge fund peer group indexes

## Code & tools
- `PortfolioAnalytics`
- `PerformanceAnalytics`
- `xts`
- `rugarch`
- `rmgarch`
- `DEoptim`

## Key findings
- Random Portfolios help build intuition about objectives and constraints.  
  > Random Portfolios can help you build intuition about your objectives and constraints
- Out-of-sample performance evaluation is critical for refining portfolio strategies.  
  > Rebalancing periodically and examining out of sample performance will help refine objectives
- Differential Evolution significantly reduces optimization convergence time.  
  > using DEoptim will massively shorten time to converge, easily an order of magnitude
- Equal Risk Contribution portfolios diversify downside risk effectively.  
  > Use (percentage) ETL contributions to directly diversify downside risk among components
- Historical moments perform poorly during market regime shifts.  
  > the historical sample moments work fine as predictors in normal market regimes, but very poorly when the market regime shifts

## Applications
- strategic asset allocation
- risk management frameworks
- portfolio optimization
- hedge fund performance analysis

## References cited
- Differential Evolution - A Practical Approach to Global Optimization by Price, K.V., Storn, R.M., Lampinen J.A

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Differential Evolution: A Practical Approach to Global Optimization. Kenneth V. Price, Rainer M. Storn, Jouni A. Lampinen (2005). <https://doi.org/10.1007/3-540-31306-0>

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/carl_and_peterson.md`](../wiki/speakers/carl_and_peterson.md)
- [`methods/random_portfolios.md`](../wiki/methods/random_portfolios.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (5/5)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__carl_and_peterson&talk=2012__carl_and_peterson).

