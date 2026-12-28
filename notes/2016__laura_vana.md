---
type: Talk
title: Portfolio Optimization Modeling
description: A simple and contemporary way to model and solve complex portfolio optimization problems with R.
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Laura Vana
speaker_slug: laura_vana
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/LauraVana.pdf"
file_local: "./_cache/files/2016/2016__laura_vana.pdf"
slug: 2016__laura_vana
status: archived
tags: [osqf, 2016, laura_vana, portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Portfolio Optimization Modeling

_2016 · Laura Vana (WU Vienna University of Economics and Business)_

**Headline:** A simple and contemporary way to model and solve complex portfolio optimization problems with R.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/LauraVana.pdf>
- Local: `./_cache/files/2016/2016__laura_vana.pdf`
- Talk type: Lightning

## Topics
- portfolio optimization
- risk measures
- R programming
- optimization modeling
- financial modeling

## Methods
- Markowitz model
- CVaR (Conditional Value at Risk)
- cardinality constraints
- turnover constraints

## Datasets used
- djia2013

## Code & tools
- `ROML.portfolio`
- `ROI`
- `glpk`
- R Optimization Modeling Language (ROML)

## Key findings
- ROML.portfolio implements extensive risk/return measures including CVaR, omega, and minimax.  
  > Extensive set of complex and creative risk and return-risk measures implemented, e.g., markowitz reward mad downside_var ... cvar omega ...
- Portfolio constraints like cardinality and turnover are supported via ROML's syntax.  
  > Different constraints: cardinality, turnover, ... All standard functionalities of the generalized AML.
- The package allows specifying 95% CVaR as the risk measure in optimization models.  
  > m$minimize(cvar(portfolio, 0.95))
- The djia2013 dataset is used in example code for portfolio optimization.  
  > data(djia2013)

## Applications
- portfolio optimization

## References cited
- Kurt Hornik, David Meyer, Florian Schwendinger, and Stefan Theussl. ROI: R Optimization Infrastructure, 2016.

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/laura_vana.md`](../wiki/speakers/laura_vana.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__laura_vana&talk=2016__laura_vana).

