---
type: Talk
title: Portfolio Selection with Multiple Criteria Objectives
description: "The talk discusses portfolio optimization using multi-criteria methods like NSGA-II and weighted-sum approaches, applied to multi-asset portfolios with objectives on return, risk, and diversification."
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Bernhard Pfaff
speaker_slug: bernhard_pfaff
talk_type: Talk
time_slot: "09:35 - 09:55"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/BernhardPfaff.pdf"
file_local: "./_cache/files/2016/2016__bernhard_pfaff.pdf"
slug: 2016__bernhard_pfaff
status: archived
tags: [osqf, 2016, bernhard_pfaff, portfolio_selection]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Portfolio Selection with Multiple Criteria Objectives

_2016 · Bernhard Pfaff (Invesco Asset Management GmbH)_

**Headline:** The talk discusses portfolio optimization using multi-criteria methods like NSGA-II and weighted-sum approaches, applied to multi-asset portfolios with objectives on return, risk, and diversification.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/BernhardPfaff.pdf>
- Local: `./_cache/files/2016/2016__bernhard_pfaff.pdf`
- Talk type: Talk
- Time slot: 09:35 - 09:55

## Topics
- portfolio selection
- multi-criteria optimization
- Pareto efficiency
- asset management

## Methods
- NSGA-II
- weighted-sum method
- R package mco
- R package FRAPO

## Datasets used
- MultiAsset (month-end data 11/2004-11/2011)

## Code & tools
- R
- `mco`
- `FRAPO`
- `scatterplot3d`

## Key findings
- NSGA-II algorithm is used to find Pareto-efficient solutions in portfolio optimization.  
  > Solutions can be determined by genetic NSGA-II algorithm.
- The MultiAsset dataset contains month-end data from 11/2004 to 11/2011.  
  > Data set MultiAsset contained in FRAPO: month-end data from 11/2004 until 11/2011.
- Three objectives are optimized: mean return, volatility, and dispersion of risk contributions.  
  > MCO conisting of three objectives: 1 mean return, 2 volatility, and 3 dispersion of risk contributions.

## Applications
- multi-asset portfolio optimization
- risk management

## References cited
- Hirschberger et al. (2013)
- Deb et al. (2011)
- Steuer et al. (2005)
- Steuer et al. (2013)
- Utz et al. (2015)
- Mersmann (2014)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- mco: Multiple Criteria Optimization Algorithms and Related Functions. Olaf Mersmann (2008), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.mco> (free copy: <https://cran.r-project.org/web/packages/mco/mco.pdf>)
- akima: Interpolation of Irregularly and Regularly Spaced Data. Hiroshi Akima, Albrecht Gebhardt (1998), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.akima> (free copy: <https://cran.r-project.org/web/packages/akima/akima.pdf>)
- Multi-objective Optimisation Using Evolutionary Algorithms: An Introduction. Kalyanmoy Deb (2011), *Multi-objective Evolutionary Optimisation for Product Design and Manufacturing*. <https://doi.org/10.1007/978-0-85729-652-8_1>
- Genetic Algorithms and Machine Learning. David E. Goldberg, John H. Holland (1988), *Machine Learning*. <https://doi.org/10.1023/a:1022602019183> (free copy: <https://link.springer.com/content/pdf/10.1007/BF00113892.pdf>)
- ggtern: An Extension to 'ggplot2', for the Creation of Ternary Diagrams. Nicholas Hamilton (2013), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.ggtern> (free copy: <https://cran.r-project.org/web/packages/ggtern/ggtern.pdf>)
- Computing the Nondominated Surface in Tri-Criterion Portfolio Selection. Markus Hirschberger, Ralph E. Steuer, Sebastian Utz et al. (2013), *Operations Research*. <https://doi.org/10.1287/opre.1120.1140> (free copy: <https://opus.bibliothek.uni-augsburg.de/opus4/files/94250/94250.pdf>)
- scatterplot3d - An R Package for Visualizing Multivariate Data. Uwe Ligges, Martin Mächler (2003), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v008.i11>
- An Introduction to Genetic Algorithms. Melanie Mitchell (1996). <https://doi.org/10.7551/mitpress/3927.001.0001>
- fields: Tools for Spatial Data. Douglas Nychka, Reinhard Furrer, John Paige et al. (2001), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.fields> (free copy: <https://cran.r-project.org/web/packages/fields/fields.pdf>)
- PerformanceAnalytics: Econometric Tools for Performance and Risk Analysis. Brian G. Peterson, Peter Carl (2007), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.performanceanalytics> (free copy: <https://cran.r-project.org/web/packages/PerformanceAnalytics/PerformanceAnalytics.pdf>)
- FRAPO: Financial Risk Modelling and Portfolio Optimisation with R. Bernhard Pfaff (2012), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.frapo> (free copy: <https://cran.r-project.org/web/packages/FRAPO/FRAPO.pdf>)
- Overviewing the transition of Markowitz bi-criterion portfolio selection to tri-criterion portfolio selection. Ralph E. Steuer, Maximilian Wimmer, Markus Hirschberger (2013), *Journal of Business Economics*. <https://doi.org/10.1007/s11573-012-0642-4> (free copy: <https://doi.org/10.5283/epub.27159>)
- fPortfolio: Rmetrics - Portfolio Selection and Optimization. Diethelm Wuertz, Tobias Setz, Yohan Chalabi et al. (2005), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.fportfolio> (free copy: <https://cran.r-project.org/web/packages/fPortfolio/fPortfolio.pdf>)
- Tri-criterion modeling for constructing more-sustainable mutual funds. Sebastian Utz, Maximilian Wimmer, Ralph E. Steuer (2015), *European Journal of Operational Research*. <https://doi.org/10.1016/j.ejor.2015.04.035> (free copy: <https://opus.bibliothek.uni-augsburg.de/opus4/frontdoor/index/index/docId/94245>)
- Practical Goal Programming. Dylan Jones, Mehrdad Tamiz (2010), *International Series in Operations Research & Management Science*. <https://doi.org/10.1007/978-1-4419-5771-9>

## See also
- [`years/2016.md`](../years/2016.md)
- [`speakers/bernhard_pfaff.md`](../speakers/bernhard_pfaff.md)
- [`topics/portfolio_selection.md`](../topics/portfolio_selection.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__bernhard_pfaff&talk=2016__bernhard_pfaff).

