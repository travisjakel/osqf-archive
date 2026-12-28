---
type: Talk
title: Time Series Forecasting with State Space Models
description: "Tutorial on state space models for time series forecasting using R, covering the dlm package and applications to ARMA, regression, and stochastic volatility models."
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Yollin/Zivot
speaker_slug: yollin_and_zivot
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/Zivot%2BYollin.pdf"
file_local: "./_cache/files/2012/2012__yollin_and_zivot.pdf"
slug: 2012__yollin_and_zivot
status: archived
tags: [osqf, 2012, yollin_and_zivot, state_space_models, kalman_filter]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Time Series Forecasting with State Space Models

_2012 · Yollin/Zivot (University of Washington)_

**Headline:** Tutorial on state space models for time series forecasting using R, covering the dlm package and applications to ARMA, regression, and stochastic volatility models.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/Zivot%2BYollin.pdf>
- Local: `./_cache/files/2012/2012__yollin_and_zivot.pdf`
- Talk type: Tutorial

## Topics
- state space models
- time series forecasting
- dynamic linear models
- stochastic volatility
- R programming

## Methods
- Kalman filter
- maximum likelihood estimation
- exponential smoothing
- time series cross-validation

## Datasets used
*(none extracted)*

## Code & tools
- `dlm`
- `forecast`
- `PerformanceAnalytics`
- R

## Key findings
- State space models decompose time series into measurement and transition equations with Gaussian assumptions.  
  > Linear-Gaussian state space model consists of a measurement equation relating observed data to a state vector and a Markovian transition equation.
- The dlm package in R provides functions for specifying and estimating state space models.  
  > State space models in dlm are represented as lists with named components associated with the system matrices and initial value parameters.
- Kalman filter recursions enable optimal signal extraction and prediction in state space models.  
  > The Kalman filter is a set of recursion equations for determining the optimal estimates of the state vector given information available at time t.
- Time-varying parameter models can be estimated using maximum likelihood via the dlmMLE function.  
  > The parameter vector ψ can be estimated by maximum likelihood using the prediction error decomposition of the log-likelihood.

## Applications
- financial time series analysis
- regression with time-varying coefficients
- volatility forecasting

## References cited
- Dynamic Linear Models with R (Petris et al., 2009)
- Time Series Analysis by State Space Methods (Durbin & Koopman, 2001)
- Forecasting with Exponential Smoothing (Hyndman et al., 2008)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Forecasting with Exponential Smoothing. Rob Hyndman, Anne Koehler, Keith Ord et al. (2008), *Springer Series in Statistics*. <https://doi.org/10.1007/978-3-540-71918-2>
- Time Series Analysis by State Space Methods. James Durbin, Siem Jan Koopman (2012). <https://doi.org/10.1093/acprof:oso/9780199641178.001.0001>
- Dynamic Linear Models with R. Patrizia Campagnoli, Sonia Petrone, Giovanni Petris (2009). <https://doi.org/10.1007/b135794> (free copy: <https://zenodo.org/records/14369416>)

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/yollin_and_zivot.md`](../wiki/speakers/yollin_and_zivot.md)
- [`topics/state_space_models.md`](../wiki/topics/state_space_models.md)
- [`methods/kalman_filter.md`](../wiki/methods/kalman_filter.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__yollin_and_zivot&talk=2012__yollin_and_zivot).

