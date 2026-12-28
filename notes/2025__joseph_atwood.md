---
type: Talk
title: Simulating Multivariate Variables Using Non-Parametric Smoothed Historical Data Procedures
description: Simulating multivariate variables using non-parametric smoothed historical data procedures to assess portfolio risk and generate potential future VaR/cVaR levels.
timestamp: "2026-12-28T00:00:00Z"
year: 2025
date: ~
speaker: Joseph Atwood
speaker_slug: joseph_atwood
talk_type: Lightning
time_slot: "11:50 - 11:57"
file_format: pdf
file_url: "https://www.osqf.org/archive/2025/JosephAtwood.pdf"
file_local: "./_cache/files/2025/2025__joseph_atwood.pdf"
slug: 2025__joseph_atwood
status: archived
tags: [osqf, 2025, joseph_atwood, risk_management]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Simulating Multivariate Variables Using Non-Parametric Smoothed Historical Data Procedures

_2025 · Joseph Atwood (Montana State University - Bozeman)_

**Headline:** Simulating multivariate variables using non-parametric smoothed historical data procedures to assess portfolio risk and generate potential future VaR/cVaR levels.

## Source
- File format: `pdf`
- URL: <https://www.osqf.org/archive/2025/JosephAtwood.pdf>
- Local: `./_cache/files/2025/2025__joseph_atwood.pdf`
- Talk type: Lightning
- Time slot: 11:50 - 11:57

## Topics
- risk management
- historical data simulation
- non-parametric methods
- copula models
- portfolio risk assessment

## Methods
- kernel density estimation
- historical copula binding
- rank-order transformation
- smoothing procedures
- Monte Carlo simulation

## Datasets used
*(none extracted)*

## Code & tools
- R
- density()
- sample()
- rankorder()
- copula package

## Key findings
- Non-parametric historical procedures avoid marginal distribution estimation and dependency structure modeling.  
  > Nonparametric and distribution free. Does not require the estimation/modeling of each asset's marginal distribution.
- Historical copulas provide more flexible dependency modeling than empirical copulas.  
  > Historical copulas are related to empirical copulas but are (in our opinion) more flexible and often generate more consistent results.
- Smoothing HCOP improves serial dependency modeling for multivariate normality.  
  > HCOPN ~ MVN(mean(Y), cov(Y)) since Y and HCOP have the same mean and covariance matrix.

## Applications
- risk management
- portfolio optimization

## References cited
- Atwood (2025)
- Butler and Schachter (1996)
- Hull (2023)
- McNeil et al. (2015)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Modeling Multivariate Variables Using Historical Copulas. Joseph Atwood (2025). <https://doi.org/10.2139/ssrn.5337931>

## See also
- [`years/2025.md`](../wiki/years/2025.md)
- [`speakers/joseph_atwood.md`](../wiki/speakers/joseph_atwood.md)
- [`topics/risk_management.md`](../wiki/topics/risk_management.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202025__joseph_atwood&talk=2025__joseph_atwood).

