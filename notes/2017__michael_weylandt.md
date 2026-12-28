---
type: Talk
title: Convex Optimization for High-Dimensional Portfolio Construction
description: "This talk explains how convex optimization techniques, particularly Lasso and its variants, can be applied to high-dimensional portfolio construction problems with constraints like sparsity and diversification."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Michael Weylandt
speaker_slug: michael_weylandt
talk_type: Lightning
time_slot: "11:05 - 11:35"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/MichaelWeylandt.pdf"
file_local: "./_cache/files/2017/2017__michael_weylandt.pdf"
slug: 2017__michael_weylandt
status: archived
tags: [osqf, 2017, michael_weylandt, portfolio_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Convex Optimization for High-Dimensional Portfolio Construction

_2017 · Michael Weylandt (Rice University)_

**Headline:** This talk explains how convex optimization techniques, particularly Lasso and its variants, can be applied to high-dimensional portfolio construction problems with constraints like sparsity and diversification.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/MichaelWeylandt.pdf>
- Local: `./_cache/files/2017/2017__michael_weylandt.pdf`
- Talk type: Lightning
- Time slot: 11:05 - 11:35

## Topics
- portfolio optimization
- convex optimization
- sparsity
- statistical learning
- constrained optimization

## Methods
- Markowitz problem
- Ordinary Least Squares (OLS)
- Lasso
- Group Lasso
- Exclusive Lasso

## Datasets used
*(none extracted)*

## Code & tools
- `glmnet`

## Key findings
- The Markowitz portfolio optimization problem can be reformulated as an OLS regression problem.  
  > arg min ||(1 n λ/2) - R w||2 2 ⇔ arg min ||y - X β||2 2
- Constrained portfolio optimization (e.g., limiting to K assets) is NP-hard but can be approximated using Lasso techniques.  
  > NP-HARD... arg min w ∈ R P : || w || 0 ≤ K || (1 n λ / 2) - R w || 2 2
- Lasso promotes sparsity through 'sharp corners' in the optimization landscape.  
  > 'Sharp corners' give sparsity [CRPW12]

## Applications
- portfolio construction
- risk management

## References cited
- [BDM+09]
- [BKM16]
- [CA15]
- [Cha13]
- [CRPW12]
- [FHT10]
- [GR04]
- [HTF09]
- [HTW15]
- [JOV09]
- [JWHT13]
- [Tib96]
- [Tib15]
- [YL06]
- [ZHT07]
- [ZJH10]

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Model Selection and Estimation in Regression with Grouped Variables. Ming Yuan, Yi Lin (2005), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/j.1467-9868.2005.00532.x> (free copy: <https://academic.oup.com/jrsssb/article-pdf/68/1/49/49794691/jrsssb_68_1_49.pdf>)
- Degrees of freedom and model search. Ryan J. Tibshirani (2015), *Statistica Sinica*. <https://doi.org/10.5705/ss.2014.147> (free copy: <https://arxiv.org/pdf/1402.1920>)
- Assumptionless consistency of the Lasso. Sourav Chatterjee (2013), *arXiv*. <https://arxiv.org/abs/1303.5817> (free copy: <https://arxiv.org/abs/1303.5817>)
- Within Group Variable Selection through the Exclusive Lasso. Frederick Campbell, Genevera I. Allen (2015), *arXiv*. <https://arxiv.org/abs/1505.07517> (free copy: <https://arxiv.org/abs/1505.07517>)

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/michael_weylandt.md`](../wiki/speakers/michael_weylandt.md)
- [`topics/portfolio_optimization.md`](../wiki/topics/portfolio_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__michael_weylandt&talk=2017__michael_weylandt).

