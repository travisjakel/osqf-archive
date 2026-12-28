---
type: Talk
title: Dynamic Multiple Quantile Models
description: Dynamic multiple quantile models ensuring monotonicity via spacing-based construction and score-driven updates for risk management and density prediction
timestamp: "2026-12-28T00:00:00Z"
year: 2022
date: ~
speaker: Leopoldo Catania
speaker_slug: leopoldo_catania
talk_type: Talk
time_slot: "11:15 - 11:35"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2022/LeopoldoCatania.pdf"
file_local: "./_cache/files/2022/2022__leopoldo_catania.pdf"
slug: 2022__leopoldo_catania
status: archived
tags: [osqf, 2022, leopoldo_catania]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Dynamic Multiple Quantile Models

_2022 · Leopoldo Catania (Aarhus University)_

**Headline:** Dynamic multiple quantile models ensuring monotonicity via spacing-based construction and score-driven updates for risk management and density prediction

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2022/LeopoldoCatania.pdf>
- Local: `./_cache/files/2022/2022__leopoldo_catania.pdf`
- Talk type: Talk
- Time slot: 11:15 - 11:35

## Topics
- dynamic quantile modeling
- risk management
- statistical inference for quantiles
- time series forecasting
- non-crossing quantile estimation
- score-driven models

## Methods
- quantile spacings method
- score-driven parameter updating
- M-estimation
- asymmetric Laplace likelihood
- non-crossing quantile constraints

## Datasets used
- Microsoft Corporation daily returns (2010-2018)
- CPI time series

## Code & tools
- `RcppArmadillo`
- `DEoptim`
- CRAN (R package)

## Key findings
- Quantile monotonicity ensured by construction through spacing parameters  
  > First contribution of the project: A multiple quantile model satisfying the non crossing condition by construction
- Score-driven updates use gradient of multiple quantile loss function  
  > Second contribution of the project: the forcing variable is proportional to the derivative of the quantile loss function
- Asymptotic normality established for parameter estimates  
  > sqrt(T)(widehat{theta}_T - theta_0) to_d N(0, Q_0^{-1} V_0 Q_0^{-1})

## Applications
- Risk Management
- Moments and Density predictions

## References cited
- Engle and Manganelli (2004)
- Koenker and Xiao (2006)
- Patton et al. (2019)
- White et al. (2015)
- Harvey (2013)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Quantile Spacings: An Interpretable and Scalable Approach to Distributional Modeling. Lawrence Schmidt, Yinchu Zhu (2013). <https://doi.org/10.2139/ssrn.2220901>

## See also
- [`years/2022.md`](../wiki/years/2022.md)
- [`speakers/leopoldo_catania.md`](../wiki/speakers/leopoldo_catania.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202022__leopoldo_catania&talk=2022__leopoldo_catania).

