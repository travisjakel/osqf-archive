---
type: Talk
title: Estimating High Dimensional Covariance Matrices Using a Factor Model
description: "Proposes two new high-dimensional covariance matrix estimators using factor models and SVD, with applications to portfolio optimization and volatility forecasting."
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Celine Sun
speaker_slug: celine_sun
talk_type: Lightning
time_slot: "16:45 - 16:51"
file_format: ppt
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/CelineSun.ppt"
file_local: "./_cache/files/2013/2013__celine_sun.ppt"
slug: 2013__celine_sun
status: archived
tags: [osqf, 2013, celine_sun, covariance_matrix_estimation]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Estimating High Dimensional Covariance Matrices Using a Factor Model

_2013 · Celine Sun (UNIVERSITY of WASHINGTON)_

**Headline:** Proposes two new high-dimensional covariance matrix estimators using factor models and SVD, with applications to portfolio optimization and volatility forecasting.

## Source
- File format: `ppt`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/CelineSun.ppt>
- Local: `./_cache/files/2013/2013__celine_sun.ppt`
- Talk type: Lightning
- Time slot: 16:45 - 16:51

## Topics
- covariance matrix estimation
- factor models
- SVD
- volatility indices
- portfolio optimization

## Methods
- Factor-Model Based Estimator
- SVD based Estimator
- Cross-sectional Volatility (CSV)

## Datasets used
*(none extracted)*

## Code & tools
- R

## Key findings
- Two new estimators allow full rank covariance matrices even when N>T  
  > -Using the factor model and SVD to estimate such that the covariance estimator is full rank
- Portfolios using these estimators achieve lower volatility  
  > The portfolios constructed based on my estimators have lower volatility
- CSV correlates with future volatility and VIX  
  > The correlation between VIX and CSV of specific return is 0.62.

## Applications
- portfolio optimization
- volatility forecasting

## References cited
*(none extracted)*

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/celine_sun.md`](../wiki/speakers/celine_sun.md)
- [`topics/covariance_matrix_estimation.md`](../wiki/topics/covariance_matrix_estimation.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__celine_sun&talk=2013__celine_sun).

