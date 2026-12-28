---
type: Talk
title: Feasible Space Analysis and Hierarchical Optimization with PortfolioAnalytics
description: PortfolioAnalytics is an R package for portfolio optimization with complex constraints and hierarchical structures.
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Ross Bennett
speaker_slug: ross_bennett
talk_type: Tutorial
time_slot: ~
file_format: html
file_url: "http://rossb34.github.io/PortfolioAnalyticsPresentation2016"
file_local: "./_cache/files/2016/2016__ross_bennett.html"
slug: 2016__ross_bennett
status: archived
tags: [osqf, 2016, ross_bennett, portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Feasible Space Analysis and Hierarchical Optimization with PortfolioAnalytics

_2016 · Ross Bennett_

**Headline:** PortfolioAnalytics is an R package for portfolio optimization with complex constraints and hierarchical structures.

## Source
- File format: `html`
- URL: <http://rossb34.github.io/PortfolioAnalyticsPresentation2016>
- Local: `./_cache/files/2016/2016__ross_bennett.html`
- Talk type: Tutorial

## Topics
- portfolio optimization
- hierarchical optimization
- feasible space analysis
- R package development

## Methods
- simplex method
- differential evolution (DEoptim)
- particle swarm optimization (pso)
- generalized simulated annealing (GenSA)
- ROI solvers

## Datasets used
- EDHEC-Risk Alternative Indexes monthly returns 1/31/1997-12/31/2014

## Code & tools
- `PortfolioAnalytics`
- `DEoptim`
- `pso`
- `GenSA`
- `PerformanceAnalytics`
- NMOF gridSearch
- `ROI`
- `GLPK`
- `Symphony`
- `quadprog`

## Key findings
- PortfolioAnalytics supports custom moment functions and solver-agnostic optimization.  
  > user defined moment functions (e.g. covariance matrix, return projections) solver agnostic
- The package implements three random portfolio generation methods.  
  > PortfolioAnalytics has three methods to generate random portfolios.
- Hierarchical optimization allows expressing views to adjust short portfolio exposure.  
  > reduce exposure to the short portfolio when in regime 1

## Applications
- portfolio optimization
- risk management
- asset allocation

## References cited
- Ledoit and Wolf (2003): 'The central message...'
- Improved Forecasts of Higher-Order Co-moments...

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/ross_bennett.md`](../wiki/speakers/ross_bennett.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__ross_bennett&talk=2016__ross_bennett).

