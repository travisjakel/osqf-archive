---
type: Talk
title: A Bayesian Multivariate Functional Dynamic Linear Model
description: "A Bayesian model for multivariate functional time series, decomposing data into dynamic factors and functional components using splines and MCMC."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Daniel Kowal
speaker_slug: daniel_kowal
talk_type: Talk
time_slot: "09:55 - 10:15"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/DanielKowal.pdf"
file_local: "./_cache/files/2017/2017__daniel_kowal.pdf"
slug: 2017__daniel_kowal
status: archived
tags: [osqf, 2017, daniel_kowal, gibbs_sampling]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# A Bayesian Multivariate Functional Dynamic Linear Model

_2017 · Daniel Kowal (Cornell University and Rice University)_

**Headline:** A Bayesian model for multivariate functional time series, decomposing data into dynamic factors and functional components using splines and MCMC.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/DanielKowal.pdf>
- Local: `./_cache/files/2017/2017__daniel_kowal.pdf`
- Talk type: Talk
- Time slot: 09:55 - 10:15

## Topics
- Bayesian multivariate functional models
- dynamic linear models
- functional data analysis
- stochastic volatility
- financial time series

## Methods
- Gibbs sampling
- Kalman filter (KFAS)
- nonparametric regression with splines
- roughness penalty priors

## Datasets used
- FED Yield Curve data
- UK_Yields (commented out example)

## Code & tools
- `KFAS`
- FDLM R package
- R functions: fdlm(), sampleFLC(), SSMcustom()

## Key findings
- FDLM decomposes functional time series into dynamic factors and functional components via nonparametric regression with splines.  
  > Decompose a functional time series y t into • functional component {f k (T )
- Factor loading curves are estimated using splines with roughness penalties in the prior.  
  > d k ~ N ( ∇ , λ k -1 ∇ 2 -1 ) Flexible, computationally efficient, and smooth
- MCMC sampling algorithm enables joint estimation of factors, error variances, and basis coefficients.  
  > Sample the factors, {βk,t}, ... Sample the factor loading curves, {fk}

## Applications
- finance/economics
- neuroscience
- astronomy

## References cited
- KFAS (Helske, 2017)
- Kowal et al. (2016) Bayesian multivariate functional dynamic linear model

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- A Bayesian Multivariate Functional Dynamic Linear Model. Daniel R. Kowal, David S. Matteson, David Ruppert (2017), *Journal of the American Statistical Association*. <https://doi.org/10.1080/01621459.2016.1165104> (free copy: <https://arxiv.org/pdf/1411.0764>)
- KFAS: Exponential Family State Space Models in R. Jouni Helske (2017), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v078.i10> (free copy: <https://www.jstatsoft.org/index.php/jss/article/view/v078i10/v78i10.pdf>)

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/daniel_kowal.md`](../wiki/speakers/daniel_kowal.md)
- [`methods/gibbs_sampling.md`](../wiki/methods/gibbs_sampling.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__daniel_kowal&talk=2017__daniel_kowal).

