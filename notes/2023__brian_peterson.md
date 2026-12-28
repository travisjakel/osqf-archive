---
type: Talk
title: Design and Analysis of (Backtest) Experiments
description: Applying Design of Experiments (DoE) methodology to optimize quantitative trading strategies by systematically testing parameter interactions and reducing overfitting risks.
timestamp: "2026-12-28T00:00:00Z"
year: 2023
date: ~
speaker: Brian Peterson
speaker_slug: brian_peterson
talk_type: Talk
time_slot: "09:40 - 10:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/BrianPeterson.pdf"
file_local: "./_cache/files/2023/2023__brian_peterson.pdf"
slug: 2023__brian_peterson
status: archived
tags: [osqf, 2023, brian_peterson]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Design and Analysis of (Backtest) Experiments

_2023 · Brian Peterson_

**Headline:** Applying Design of Experiments (DoE) methodology to optimize quantitative trading strategies by systematically testing parameter interactions and reducing overfitting risks.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/BrianPeterson.pdf>
- Local: `./_cache/files/2023/2023__brian_peterson.pdf`
- Talk type: Talk
- Time slot: 09:40 - 10:00

## Topics
- backtest experiments
- Design of Experiments
- parameter optimization
- statistical methods in quantitative finance

## Methods
- screening designs
- full factorial designs
- fractional factorial designs
- Fedorov algorithm
- linear regression analysis
- Bonferroni correction
- Holm-Bonferroni method

## Datasets used
- ParamStats
- ParamStats.fap

## Code & tools
- lm (R)
- expand.grid (R)
- AlgDesign (R)
- quantstrat (R)
- apply.paramset() (R)

## Key findings
- Fedorov fractional factorial design reduced 110,000 parameter combinations to 80 valid sets while retaining 99.5% of degrees of freedom.  
  > Degrees of freedom report for strategy: constrained.Fedorov Total market observations: 52029 Degrees of freedom consumed by strategy: 257 Total degrees of freedom remaining: 51772 Pct. Degrees of Freedom: 99.51%
- Parameter interactions in Bollinger Band strategies showed mostly insignificant effects despite significant individual parameter impacts.  
  > we can also see that the parameter interactions are generally not significant
- Constrained Fedorov designs produced parameter combinations nearly as effective as brute-force methods but with 99.9% fewer trials.  
  > the 'optimal' parameter combinations from the Federov design are very close to the brute force design
- Linear regression on ParamStats showed standard deviation parameter had largest impact on net trading profit (coefficient -1,545.106)  
  > -1,545.106*** -9,629.542** -0.235*** -0.561

## Applications
- quantitative strategy optimization
- backtesting efficiency improvements
- overfitting mitigation

## References cited
- Harvey and Liu 2015
- Bailey and López de Prado 2014
- Viana 2016
- Overstall, Woods, and Adamou 2017

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The Deflated Sharpe Ratio: Correcting for Selection Bias, Backtest Overfitting, and Non-Normality. David H. Bailey, Marcos López de Prado (2014), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2014.40.5.094> (free copy: <https://doi.org/10.2139/ssrn.2460551>)
- Backtesting. Campbell R. Harvey, Yan Liu (2013). <https://doi.org/10.2139/ssrn.2345489>
- Design and Analysis of Experiments. Angela Dean, Daniel Voss, Danel Draguljić (2017), *Springer Texts in Statistics*. <https://doi.org/10.1007/978-3-319-52250-0>
- Optimal experimental design. Valerii Fedorov (2010), *WIREs Computational Statistics*. <https://doi.org/10.1002/wics.100>
- Design and Analysis of Experiments with R. John Lawson (2014). <https://doi.org/10.1201/b17883>
- acebayes: An R Package for Bayesian Optimal Design of Experiments via Approximate Coordinate Exchange. Antony M. Overstall, David C. Woods, Maria Adamou (2020), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v095.i13>

## See also
- [`years/2023.md`](../wiki/years/2023.md)
- [`speakers/brian_peterson.md`](../wiki/speakers/brian_peterson.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (4/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202023__brian_peterson&talk=2023__brian_peterson).

