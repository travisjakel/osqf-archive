---
type: Talk
title: Robust Statistics in Finance
description: This talk explains how robust statistical methods improve portfolio construction by reducing sensitivity to outliers compared to classical techniques like least squares regression.
timestamp: "2026-11-10T00:00:00Z"
year: 2012
date: ~
speaker: Martin
speaker_slug: martin
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/DougMartin.pdf"
file_local: "./_cache/files/2012/2012__martin.pdf"
slug: 2012__martin
status: archived
tags: [osqf, 2012, martin, robust_statistics, robust_regression]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-11-10T19:30:53Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Robust Statistics in Finance

_2012 · Martin (University of Washington)_

**Headline:** This talk explains how robust statistical methods improve portfolio construction by reducing sensitivity to outliers compared to classical techniques like least squares regression.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/DougMartin.pdf>
- Local: `./_cache/files/2012/2012__martin.pdf`
- Talk type: Tutorial

## Topics
- robust statistics
- portfolio construction
- outlier detection
- factor models
- risk management

## Methods
- robust regression
- LTS regression
- robust covariance estimation
- robust beta calculation
- robust ANOVA

## Datasets used
- Wagner Data (Hubert and Rousseeuw, 1997)

## Code & tools
- R package 'robust'
- R package 'robustbase'

## Key findings
- Classical beta estimates can be highly misleading due to outliers (e.g., 3.17 vs robust 1.13)  
  > CLASSICAL BETA = 3.17... predicts future betas poorly!
- Robust methods provide more stable relationships in size-return studies  
  > Positive relationship is rather constant... even at 1% trimming
- Robust regression reduces bias in factor models  
  > Reduced bias and variability of exposures estimates... more accurate robust t-statistics

## Applications
- portfolio construction
- risk analysis
- factor model estimation

## References cited
- Maronna, R. Martin, R.D., and Yohai, V. J. (2006). Robust Statistics: Theory and Methods, Wiley.
- Martin, R. D., Clark, A and Green, C. G. (2010). 'Robust Portfolio Construction'
- Bailer, H., Maravina, T. and Martin, R. D. (2012). 'Robust Betas for Asset Managers'

## See also
- [`years/2012.md`](../years/2012.md)
- [`speakers/martin.md`](../speakers/martin.md)
- [`topics/robust_statistics.md`](../topics/robust_statistics.md)
- [`methods/robust_regression.md`](../methods/robust_regression.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=0% (0/3), source=ocr(paddle)*

