---
type: Talk
title: Build a Better Elastic Net Forecast With Custom Penalties
description: Enhancing elastic net forecasts using contribution limits to prevent over-reliance on individual features in financial prediction models
timestamp: "2026-12-28T00:00:00Z"
year: 2025
date: ~
speaker: Petri Fast
speaker_slug: petri_fast
talk_type: Talk
time_slot: "13:50 - 14:10"
file_format: pptx
file_url: "https://www.osqf.org/archive/2025/PetriFast.pptx"
file_local: "./_cache/files/2025/2025__petri_fast.pptx"
slug: 2025__petri_fast
status: archived
tags: [osqf, 2025, petri_fast]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Build a Better Elastic Net Forecast With Custom Penalties

_2025 · Petri Fast (Hull Tactical Funds)_

**Headline:** Enhancing elastic net forecasts using contribution limits to prevent over-reliance on individual features in financial prediction models

## Source
- File format: `pptx`
- URL: <https://www.osqf.org/archive/2025/PetriFast.pptx>
- Local: `./_cache/files/2025/2025__petri_fast.pptx`
- Talk type: Talk
- Time slot: 13:50 - 14:10

## Topics
- Elastic Net Regression
- Contribution Constraints in Machine Learning
- Custom Penalties in Forecasting
- Financial Time Series Prediction

## Methods
- Elastic Net (L1 + L2 regularization)
- Contribution Constraint Formulation
- Gradient Descent Optimization

## Datasets used
- SPY ETF 2019-2024 (fundamental variables, VIX transforms, sentiment, price dynamics)

## Code & tools
- SSRN (paper repository)

## Key findings
- Contribution limits prevent overexposure to individual features through soft constraints  
  > scale · |βiXi(t)| ≤ L for all i,t.
- Soft constraints balance regularization and contribution limits via dual parameters  
  > Parameters: : Controls overall regularization strength; : Controls enforcement strength of concentration limits
- Capped models show improved risk-adjusted returns vs uncapped elastic net  
  > 2019 - 2024 performance of capped vs uncapped model?
- Custom penalties enable diversification while maintaining predictive power  
  > Can we limit contribution per feature? Why? Diversification

## Applications
- Financial forecasting (excess equity risk premium prediction)
- Portfolio diversification strategies

## References cited
- Zou, Hui; Hastie, Trevor (2005). "Regularization and Variable Selection via the Elastic Net".
- James, Paulson, and Rusmevichientong (2019), 'Penalized and Constrained Optimization'
- Gaines, Kim, and Hua Zhou (2018), 'Algorithms for Fitting the Constrained Lasso'

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Algorithms for Fitting the Constrained Lasso. Brian R. Gaines, Juhyun Kim, Hua Zhou (2018), *Journal of Computational and Graphical Statistics*. <https://doi.org/10.1080/10618600.2018.1473777> (free copy: <https://pmc.ncbi.nlm.nih.gov/articles/PMC6320228/pdf/nihms-1504786.pdf>)
- Regularization and Variable Selection Via the Elastic Net. Hui Zou, Trevor Hastie (2005), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/j.1467-9868.2005.00503.x> (free copy: <https://academic.oup.com/jrsssb/article-pdf/67/2/301/49795094/jrsssb_67_2_301.pdf>)
- Penalized and Constrained Optimization: An Application to High-Dimensional Website Advertising. Gareth M. James, Courtney Paulson, Paat Rusmevichientong (2019), *Journal of the American Statistical Association*. <https://doi.org/10.1080/01621459.2019.1609970>

## See also
- [`years/2025.md`](../wiki/years/2025.md)
- [`speakers/petri_fast.md`](../wiki/speakers/petri_fast.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202025__petri_fast&talk=2025__petri_fast).

