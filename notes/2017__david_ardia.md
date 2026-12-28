---
type: Talk
title: "Markov-Switching GARCH Models in R: The MSGARCH Package"
description: "Empirical study shows Markov-Switching GARCH (MSGARCH) models outperform single-regime GARCH models in risk forecasting, especially for stocks, using MCMC estimation."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: David Ardia
speaker_slug: david_ardia
talk_type: Talk
time_slot: "14:15 - 14:35"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/DavidArdia.pdf"
file_local: "./_cache/files/2017/2017__david_ardia.pdf"
slug: 2017__david_ardia
status: archived
tags: [osqf, 2017, david_ardia, volatility_modeling]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T21:34:42Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Markov-Switching GARCH Models in R: The MSGARCH Package

_2017 · David Ardia_

**Headline:** Empirical study shows Markov-Switching GARCH (MSGARCH) models outperform single-regime GARCH models in risk forecasting, especially for stocks, using MCMC estimation.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/DavidArdia.pdf>
- Local: `./_cache/files/2017/2017__david_ardia.pdf`
- Talk type: Talk
- Time slot: 14:15 - 14:35

## Topics
- volatility modeling
- GARCH models
- Markov-switching models
- risk forecasting
- Bayesian estimation

## Methods
- MSGARCH models
- GARCH models
- GJR models
- Value-at-Risk (VaR) tests
- Diebold-Mariano (DM) statistics
- MCMC estimation
- Maximum Likelihood (ML) estimation

## Datasets used
- S&P 500 stocks
- major stock indices
- currencies

## Code & tools
- MSGARCH R package

## Key findings
- MSGARCH models significantly outperform single-regime GARCH models in VaR tests for stocks (e.g., 1% VaR: GJR skS MS: 0.50 vs SR: 2.50).  
  > GJR skS
0.50
0.25
0.25
2.50
- MCMC estimation significantly improves forecasting performance over ML for MSGARCH models.  
  > Star indicates significant outperformance between MCMC and ML.
- Skewness and Student's t-distribution improve MSGARCH performance compared to normal distributions.  
  > - MSGARCH with a (skew) Student is required.
- MSGARCH with skew-normal distribution fails to capture excess kurtosis in stock returns.  
  > - MSGARCH with a (skew) Normal distribution is not able to jointly account for the switch in the parameters as well as for the excess of kurtosis exhibited from the data.

## Applications
- risk management
- VaR forecasting
- tail risk prediction

## References cited
- Ardia, D., 2008. Financial Risk Management with Bayesian Estimation of GARCH Models...
- Bauwens, L., Preminger, A., Rombouts, J.V.K., 2010. Theory and inference for a Markov switching GARCH model...
- Engle, R.F., Manganelli, S., 2004. CAViaR: Conditional autoregressive Value at Risk by regression quantiles...

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Financial Risk Management with Bayesian Estimation of GARCH Models. David Ardia (2008), *Lecture Notes in Economics and Mathematical System*. <https://doi.org/10.1007/978-3-540-78657-3>
- Theory and inference for a Markov switching GARCH model. Luc Bauwens, Arie Preminger, Jeroen V. K. Rombouts (2010), *Econometrics Journal*. <https://doi.org/10.1111/j.1368-423x.2009.00307.x> (free copy: <https://sites.uclouvain.be/econ/DP/IRES/2007-33.pdf>)
- CAViaR. Robert F Engle, Simone Manganelli (2004), *Journal of Business & Economic Statistics*. <https://doi.org/10.1198/073500104000000370> (free copy: <http://fmwww.bc.edu/RePEc/es2000/0841.pdf>)
- Forecasting Performance of Markov-Switching GARCH Models: A Large-Scale Empirical Study. David Ardia, Keven Bluteau, Kris Boudt et al. (2017), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.2918413> (free copy: <https://www.sciencedirect.com/science/article/pii/S0169207018300840/pdf>)
- Evaluating Interval Forecasts. Peter F. Christoffersen (1998), *International Economic Review*. <https://doi.org/10.2307/2527341>
- Comparing Predictive Accuracy. Francis X. Diebold, Roberto S. Mariano (1995), *Journal of Business & Economic Statistics*. <https://doi.org/10.1080/07350015.1995.10524599> (free copy: <https://ink.library.smu.edu.sg/soe_research/347>)
- On Bayesian Modeling of Fat Tails and Skewness. Carmen Fernández, Mark F. J. Steel (1998), *Journal of the American Statistical Association*. <https://doi.org/10.1080/01621459.1998.10474117> (free copy: <https://doi.org/10.2139/ssrn.821>)
- Comparing Density Forecasts Using Threshold- and Quantile-Weighted Scoring Rules. Tilmann Gneiting, Roopesh Ranjan (2011), *Journal of Business & Economic Statistics*. <https://doi.org/10.1198/jbes.2010.08110>
- A New Approach to Markov-Switching GARCH Models. M. Haas (2004), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbh020>
- Forecasting Stock Market Volatility with Regime-Switching GARCH Models. Juri Marcucci (2005), *Studies in Nonlinear Dynamics & Econometrics*. <https://doi.org/10.2202/1558-3708.1145>
- Moments of standardized Fernandez–Steel skewed distributions: Applications to the estimation of GARCH-type models. Denis-Alexandre Trottier, David Ardia (2016), *Finance Research Letters*. <https://doi.org/10.1016/j.frl.2016.05.006> (free copy: <https://doi.org/10.2139/ssrn.2656377>)
- Robust adaptive Metropolis algorithm with coerced acceptance rate. Matti Vihola (2011), *Statistics and Computing*. <https://doi.org/10.1007/s11222-011-9269-5> (free copy: <https://arxiv.org/pdf/1011.4381>)

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/david_ardia.md`](../wiki/speakers/david_ardia.md)
- [`topics/volatility_modeling.md`](../wiki/topics/volatility_modeling.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__david_ardia&talk=2017__david_ardia).

