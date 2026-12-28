---
type: Talk
title: "stochvol: Dealing with Stochastic Volatility in Time Series"
description: The R package stochvol provides methods for modeling stochastic volatility in time series data.
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Gregor Kastner
speaker_slug: gregor_kastner
talk_type: Talk
time_slot: "14:02 - 14:22"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/GregorKastner.pdf"
file_local: "./_cache/files/2014/2014__gregor_kastner.pdf"
slug: 2014__gregor_kastner
status: archived
tags: [osqf, 2014, gregor_kastner, stochastic_volatility_modeling, mcmc_estimation]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# stochvol: Dealing with Stochastic Volatility in Time Series

_2014 · Gregor Kastner_

**Headline:** The R package stochvol provides methods for modeling stochastic volatility in time series data.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/GregorKastner.pdf>
- Local: `./_cache/files/2014/2014__gregor_kastner.pdf`
- Talk type: Talk
- Time slot: 14:02 - 14:22

## Topics
- stochastic volatility modeling
- time series analysis
- Bayesian inference
- MCMC algorithms
- R package development

## Methods
- MCMC estimation
- AWOL sampling
- ASIS strategy
- stochastic volatility models
- Bayesian parameter estimation

## Datasets used
- EUR/USD daily exchange rates (2000-2010)

## Code & tools
- stochvol (R package)
- R (language)
- C
- `Matlab`

## Key findings
- SV models produce more realistic autocorrelation functions for squared returns compared to GARCH.  
  > I . . . while still showing important differences, e.g. a more realistic ACF of squared returns.
- The AWOL method enables fast joint sampling of latent variables without matrix inversion.  
  > No need to invert (band diagonal) precision matrix of latents
- ASIS strategy improves MCMC efficiency by alternating between centered and noncentered parameterizations.  
  > Sample the "critical but cheap" parameters µ, σ (and φ), twice: Once centered, and once noncentered
- Inefficiency factors for parameter estimation show ASIS reduces variance by ~30x compared to standard MCMC.  
  > Inefficiency factors for p(σ|y): 500×100k draws, T = 5k

## Applications
- financial time series analysis
- volatility forecasting
- risk management

## References cited
- Jacquier, Polson, and Rossi (1994)
- Kim, Shephard, and Chib (1998)
- Omori et al. (2007)
- Yu and Meng (2011)
- Bos (2012)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Relating Stochastic Volatility Estimation Methods. Charles S. Bos (2012), *Handbook of Volatility Models and Their Applications*. <https://doi.org/10.1002/9781118272039.ch6> (free copy: <https://papers.tinbergen.nl/11049.pdf>)
- Analysis of Exchange Rates via Multivariate Bayesian Factor Stochastic Volatility Models. Gregor Kastner, Sylvia Frühwirth-Schnatter, Hedibert F. Lopes (2013), *Springer Proceedings in Mathematics & Statistics*. <https://doi.org/10.1007/978-3-319-02084-6_35>
- Simulation smoothing for state–space models: A computational efficiency analysis. William J. McCausland, Shirley Miller, Denis Pelletier (2011), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/j.csda.2010.07.009>
- Ancillarity-sufficiency interweaving strategy (ASIS) for boosting MCMC estimation of stochastic volatility models. Gregor Kastner, Sylvia Frühwirth-Schnatter (2014), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/j.csda.2013.01.002> (free copy: <https://arxiv.org/pdf/1706.05280>)
- RcppArmadillo: Accelerating R with high-performance C++ linear algebra. Dirk Eddelbuettel, Conrad Sanderson (2014), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/j.csda.2013.02.005> (free copy: <https://eprints.qut.edu.au/57210/1/eddelbuettel_rcpp_armadillo_csda_2013.pdf>)
- Analysis of high dimensional multivariate stochastic volatility models. Siddhartha Chib, Federico Nardari, Neil Shephard (2006), *Journal of Econometrics*. <https://doi.org/10.1016/j.jeconom.2005.06.026>
- Stochastic volatility with leverage: Fast and efficient likelihood inference. Yasuhiro Omori, Siddhartha Chib, Neil Shephard et al. (2007), *Journal of Econometrics*. <https://doi.org/10.1016/j.jeconom.2006.07.008> (free copy: <https://ora.ox.ac.uk/objects/uuid:e9199508-29f0-4865-aa3e-18b06e25934f/files/mbbf1b2c5d96015b25ba25c56bc570a56>)
- Bayesian Analysis of Stochastic Volatility Models. Eric Jacquier, Nicholas G. Polson, Peter E. Rossi (1994), *Journal of Business & Economic Statistics*. <https://doi.org/10.1080/07350015.1994.10524553>
- Stochastic Volatility: Likelihood Inference and Comparison with ARCH Models. Sangjoon Kim, Neil Shepherd, Siddhartha Chib (1998), *Review of Economic Studies*. <https://doi.org/10.1111/1467-937x.00050> (free copy: <https://www.nuff.ox.ac.uk/economics/papers/1996/w26/chib8.pdf>)
- Fast Sampling of Gaussian Markov Random Fields. Håvard Rue (2001), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/1467-9868.00288> (free copy: <https://academic.oup.com/jrsssb/article-pdf/63/2/325/49590408/jrsssb_63_2_325.pdf>)
- To Center or Not to Center: That Is Not the Question—An Ancillarity–Sufficiency Interweaving Strategy (ASIS) for Boosting MCMC Efficiency. Yaming Yu, Xiao-Li Meng (2011), *Journal of Computational and Graphical Statistics*. <https://doi.org/10.1198/jcgs.2011.203main>
- Inference with normal-gamma prior distributions in regression problems. Philip J. Brown, Jim E. Griffin (2010), *Bayesian Analysis*. <https://doi.org/10.1214/10-ba507>

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/gregor_kastner.md`](../wiki/speakers/gregor_kastner.md)
- [`topics/stochastic_volatility_modeling.md`](../wiki/topics/stochastic_volatility_modeling.md)
- [`methods/mcmc_estimation.md`](../wiki/methods/mcmc_estimation.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__gregor_kastner&talk=2014__gregor_kastner).

