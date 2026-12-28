---
type: Talk
title: "mvskPortfolios: portfolio tilting to harvest higher moment gains"
description: "The talk presents a framework for portfolio tilting that incorporates higher moments (skewness, kurtosis) to improve portfolio performance beyond traditional mean-variance optimization."
timestamp: "2026-12-28T00:00:00Z"
year: 2019
date: ~
speaker: Dries Cornilly
speaker_slug: dries_cornilly
talk_type: Talk
time_slot: "15:00 - 15:20"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/DriesCornilly.pdf"
file_local: "./_cache/files/2019/2019__dries_cornilly.pdf"
slug: 2019__dries_cornilly
status: archived
tags: [osqf, 2019, dries_cornilly, portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# mvskPortfolios: portfolio tilting to harvest higher moment gains

_2019 · Dries Cornilly_

**Headline:** The talk presents a framework for portfolio tilting that incorporates higher moments (skewness, kurtosis) to improve portfolio performance beyond traditional mean-variance optimization.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/DriesCornilly.pdf>
- Local: `./_cache/files/2019/2019__dries_cornilly.pdf`
- Talk type: Talk
- Time slot: 15:00 - 15:20

## Topics
- portfolio optimization
- higher moments
- risk management
- algorithmic trading

## Methods
- maximum diversification portfolio (DR)
- equally-weighted portfolio (EW)
- minimum tracking error volatility portfolio (TE)
- mean-variance-skewness-kurtosis tilting

## Datasets used
- MSCI Europe
- MSCI USA
- MSCI Japan
- MSCI Emerging Markets
- EPRA Eurozone
- JPM EMU
- iBoxx EUR Corporate
- Bloomberg Barclays Global Aggregate Treasuries
- JPM EMBI Global Diversified Composite
- Bloomberg Barclays Global High Yield
- Bloomberg Barclays US Corporates
- Bloomberg Barclays World Govt Inflation Linked

## Code & tools
*(none extracted)*

## Key findings
- Tilting maximum diversification portfolios to emphasize higher moments improves risk-adjusted returns.  
  > DR - tilted 5% ... -11.053 ... 0.761
- Higher moment tilting reduces maximum drawdowns compared to baseline portfolios.  
  > DR - tilted 5% ... -11.053 ... 0.761
- Equally-weighted portfolios with tilt achieve better skewness and kurtosis metrics.  
  > EW - tilted 5% ... -0.197 ... 0.211
- The tilting framework uses a constrained optimization to balance moment gains against tracking error.  
  > maximize δ ... subject to TEvol(w) ≤ τ

## Applications
- portfolio management
- risk management

## References cited
- Boudt, Cornilly, Van Holle and Willems (2019). “Algorithmic portfolio tilting to harvest higher moment gains.” https://ssrn.com/abstract=3378491

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Algorithmic Portfolio Tilting to Harvest Higher Moment Gains. Kris Boudt, Dries Cornilly, Frederiek Van Holle et al. (2019), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.3378491> (free copy: <https://www.cell.com/article/S2405844020303613/pdf>)
- A Coskewness Shrinkage Approach for Estimating the Skewness of Linear Combinations of Random Variables\*. Kris Boudt, Dries Cornilly, Tim Verdonck (2018), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nby022> (free copy: <https://research.vu.nl/files/131295668/A_coskewness_shrinkage_approach_for_estimating_the_skewness_of_linear_combinations_of_random_variables.pdf>)
- Nearest Comoment Estimation with Unobserved Factors. Kris Boudt, Dries Cornilly, Tim Verdonck (2017). <https://doi.org/10.2139/ssrn.3087336> (free copy: <https://wps-feb.ugent.be/Papers/wp_19_970.pdf>)
- Mean-Variance-Skewness Portfolio Performance Gauging: A General Shortage Function and Dual Approach. Walter Briec, Kristiaan Kerstens, Octave Jokung (2007), *Management Science*. <https://doi.org/10.1287/mnsc.1060.0596>
- Toward Maximum Diversification. Yves Choueifaty, Yves Coignard (2008), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2008.35.1.40> (free copy: <https://doi.org/10.2139/ssrn.4063676>)

## See also
- [`years/2019.md`](../wiki/years/2019.md)
- [`speakers/dries_cornilly.md`](../wiki/speakers/dries_cornilly.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=0% (0/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202019__dries_cornilly&talk=2019__dries_cornilly).

