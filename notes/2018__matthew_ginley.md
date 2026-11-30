---
type: Talk
title: Approximations for Rare Events Forecasting Under Monotonic Constraints
description: "The talk presents methods for rare events forecasting using kernel density estimators and monotonic constraints, applied to corporate bankruptcy prediction."
timestamp: "2026-11-10T00:00:00Z"
year: 2018
date: ~
speaker: Matthew Ginley
speaker_slug: matthew_ginley
talk_type: Talk
time_slot: "12:55 - 13:15"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/MatthewGinley.pdf"
file_local: "./_cache/files/2018/2018__matthew_ginley.pdf"
slug: 2018__matthew_ginley
status: archived
tags: [osqf, 2018, matthew_ginley]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-11-10T19:30:53Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Approximations for Rare Events Forecasting Under Monotonic Constraints

_2018 · Matthew Ginley_

**Headline:** The talk presents methods for rare events forecasting using kernel density estimators and monotonic constraints, applied to corporate bankruptcy prediction.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/MatthewGinley.pdf>
- Local: `./_cache/files/2018/2018__matthew_ginley.pdf`
- Talk type: Talk
- Time slot: 12:55 - 13:15

## Topics
- rare events forecasting
- monotonic constraints
- bankruptcy risk modeling
- kernel density estimation (KDE)
- non-parametric models

## Methods
- Kernel Density Estimators (KDE)
- Bayesian Additive Regression Trees (BART)
- Monotonically Constrained Regression

## Datasets used
- US Listed Equity, 1965 - 2014
- Firm-Month Obs. from 2014

## Code & tools
- `ROSE`
- `BART`
- `KDE`

## Key findings
- Monotonicity can be thought of as a 'relaxation' of linearity. Very useful!  
  > Monotonicity can be thought of as a 'relaxation' of linearity. Very useful!
- Approximation using KDE and monotonic constraints enables effective modeling of rare events like bankruptcy.  
  > We can approximate the information contained in the data and then exploit the presence of monotonicity to minimize what we might have lost
- The method captures non-linear dynamics and excels in out-of-sample extrapolation for high-risk scenarios.  
  > effectively capture non-linear dynamics... shines with out of sample extrapolation in the extremes corresponding with high risk

## Applications
- corporate bankruptcy prediction
- risk management

## References cited
- Altman (1968)
- Beaver et al. (2004)
- Chava and Jarrow (2004)
- Chipman et al. (2010)
- Ferro and Stephenson (2011)
- King and Zeng (2001)
- Lunardon et al. (2014)
- Shumway (2001)

## See also
- [`years/2018.md`](../years/2018.md)
- [`speakers/matthew_ginley.md`](../speakers/matthew_ginley.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

