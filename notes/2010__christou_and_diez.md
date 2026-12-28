---
type: Talk
title: Statistical Finance for Investors Unfamiliar with Quantitative Methods
description: The stockPortfolio R package provides tools for portfolio optimization using historical stock returns and multiple models.
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Christou/Diez
speaker_slug: christou_and_diez
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Christou%2BDiez.pdf"
file_local: "./_cache/files/2010/2010__christou_and_diez.pdf"
slug: 2010__christou_and_diez
status: archived
tags: [osqf, 2010, christou_and_diez, portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Statistical Finance for Investors Unfamiliar with Quantitative Methods

_2010 · Christou/Diez (UCLA Department of Statistics)_

**Headline:** The stockPortfolio R package provides tools for portfolio optimization using historical stock returns and multiple models.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Christou%2BDiez.pdf>
- Local: `./_cache/files/2010/2010__christou_and_diez.pdf`
- Talk type: Lightning

## Topics
- portfolio optimization
- statistical finance
- R programming
- investment models
- risk management
- quantitative methods

## Methods
- variance-covariance model
- constant correlation model (CCM)
- multigroup model (MGM)
- single index model (SIM)
- getReturns()
- stockModel()
- optimalPort()
- testPort()

## Datasets used
- Yahoo Finance adjusted close prices (2004-09-01 to 2009-09-01)

## Code & tools
- R
- stockPortfolio package
- getReturns()
- stockModel()
- optimalPort()
- plot()
- summary()

## Key findings
- The package enables three-step portfolio optimization: data retrieval, modeling, and optimization.  
  > There are three simple steps to select an optimal portfolio using three functions: 1 Download data... 3 Identify the optimal portfolio.
- Four models are available including variance-covariance and single index approaches.  
  > There are four models offered: Variance-covariance (default)... Single index model (SIM).
- The single index model regresses stock returns against a market index (e.g., S&P500).  
  > Ri = αi + βi RM + ɛi where αi and βi are constants...
- Optimal portfolios visualize risk-return tradeoffs on efficient frontiers.  
  > The optimal stock portfolio is shown by the black dot on the efficient frontier...

## Applications
- portfolio optimization
- risk management
- investment strategy analysis

## References cited
*(none extracted)*

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/christou_and_diez.md`](../wiki/speakers/christou_and_diez.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__christou_and_diez&talk=2010__christou_and_diez).

