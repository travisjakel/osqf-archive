---
type: Talk
title: Nearest Comoment Estimation with Unobserved Factors and Linear Shrinkage
description: "Estimating higher-order portfolio moments (coskewness, cokurtosis) using linear shrinkage and factor models to improve risk management and portfolio optimization."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Dries Cornilly
speaker_slug: dries_cornilly
talk_type: Talk
time_slot: "14:50 - 15:10"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/DriesCornilly.pdf"
file_local: "./_cache/files/2017/2017__dries_cornilly.pdf"
slug: 2017__dries_cornilly
status: archived
tags: [osqf, 2017, dries_cornilly, higher_order_moments]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Nearest Comoment Estimation with Unobserved Factors and Linear Shrinkage

_2017 · Dries Cornilly (VUB, KU Leuven)_

**Headline:** Estimating higher-order portfolio moments (coskewness, cokurtosis) using linear shrinkage and factor models to improve risk management and portfolio optimization.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/DriesCornilly.pdf>
- Local: `./_cache/files/2017/2017__dries_cornilly.pdf`
- Talk type: Talk
- Time slot: 14:50 - 15:10

## Topics
- higher order moments
- portfolio optimization
- risk management
- linear shrinkage
- factor models

## Methods
- sample estimators for coskewness/cokurtosis
- linear shrinkage (Ledoit-Wolf)
- nearest comoment estimation with unobserved factors

## Datasets used
*(none extracted)*

## Code & tools
- `PerformanceAnalytics`
- `RcppArmadillo`

## Key findings
- Sample estimators for coskewness/cokurtosis matrices have large computational and statistical inefficiencies.  
  > Issues: computational, statistical
- Linear shrinkage reduces mean squared error by optimally combining sample and structured estimators.  
  > Improved shrinkage estimation... lower MSE, optimized target matrices
- Nearest comoment estimation extends factor models to unobserved factors via matrix decomposition.  
  > Factors are unobserved: nearest comoment estimation... (2017b)

## Applications
- risk budgets for portfolio optimization
- identifying variance/skewness hotspots
- computational efficiency improvements

## References cited
- Boudt, Cornilly, Verdonck (2017a)
- Boudt, Lu, Peeters (2015)
- Ledoit, Wolf (2003)
- Martellini, Ziemann (2010)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- A Coskewness Shrinkage Approach for Estimating the Skewness of Linear Combinations of Random Variables. Kris Boudt, Dries Cornilly, Tim Verdonck (2016), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.2839781> (free copy: <https://research.vu.nl/files/131295668/A_coskewness_shrinkage_approach_for_estimating_the_skewness_of_linear_combinations_of_random_variables.pdf>)
- Higher order comoments of multifactor models and asset allocation. Kris Boudt, Wanbo Lu, Benedict Peeters (2015), *Finance Research Letters*. <https://doi.org/10.1016/j.frl.2014.12.008> (free copy: <https://doi.org/10.2139/ssrn.2409603>)
- Improved estimation of the covariance matrix of stock returns with an application to portfolio selection. Olivier Ledoit, Michael Wolf (2003), *Journal of Empirical Finance*. <https://doi.org/10.1016/s0927-5398(03)00007-0> (free copy: <https://econ-papers.upf.edu/papers/586.pdf>)
- Improved Estimates of Higher-Order Comoments and Implications for Portfolio Selection. Lionel Martellini, Volker Ziemann (2009), *Review of Financial Studies*. <https://doi.org/10.1093/rfs/hhp099>
- Nearest Comoment Estimation with Unobserved Factors. Kris Boudt, Dries Cornilly, Tim Verdonck (2017). <https://doi.org/10.2139/ssrn.3087336> (free copy: <https://wps-feb.ugent.be/Papers/wp_19_970.pdf>)
- Estimation and decomposition of downside risk for portfolios with non-normal returns. Kris Boudt, Brian Peterson, Christophe Croux (2008), *The Journal of Risk*. <https://doi.org/10.21314/jor.2008.188> (free copy: <https://lirias.kuleuven.be/retrieve/059ab980-ab17-449a-aaa0-5a4edfd6cb9a>)
- Three‐parameter asset pricing. George P. Diacogiannis (1994), *Managerial and Decision Economics*. <https://doi.org/10.1002/mde.4090150207>
- Hot Spots™ and Hedges. Robert Litterman (1996), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.1996.052>
- The Fundamental Theorem of Parameter-Preference Security Valuation. Mark E. Rubinstein (1973), *The Journal of Financial and Quantitative Analysis*. <https://doi.org/10.2307/2329748>

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/dries_cornilly.md`](../wiki/speakers/dries_cornilly.md)
- [`topics/higher_order_moments.md`](../wiki/topics/higher_order_moments.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=0% (0/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__dries_cornilly&talk=2017__dries_cornilly).

