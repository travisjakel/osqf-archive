---
type: Talk
title: "glmnetlib: A Low-level Library for Regularized Regression"
description: "Introducing glmnetlib, a fast and extensible C++ library for regularized regression models like LASSO and Ridge"
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Michael Kane
speaker_slug: michael_kane
talk_type: Talk
time_slot: "11:25 - 11:45"
file_format: html
file_url: "https://web.archive.org/web/20160531181724/http://slides.com/michaelkane/deck-13"
file_local: "./_cache/files/2016/2016__michael_kane.html"
slug: 2016__michael_kane
status: archived
tags: [osqf, 2016, michael_kane]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# glmnetlib: A Low-level Library for Regularized Regression

_2016 · Michael Kane_

**Headline:** Introducing glmnetlib, a fast and extensible C++ library for regularized regression models like LASSO and Ridge

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20160531181724/http://slides.com/michaelkane/deck-13>
- Local: `./_cache/files/2016/2016__michael_kane.html`
- Talk type: Talk
- Time slot: 11:25 - 11:45

## Topics
- regularized regression
- C++ library development
- LASSO/Ridge algorithms
- performance optimization
- statistical modeling

## Methods
- coordinate descent
- penalized iteratively reweighted least squares (PIRLS)
- elastic net regularization
- SAFE/STRONG variable selection rules

## Datasets used
- iris (R built-in dataset)

## Code & tools
- R (randomForest, Matrix, spMatrix)
- C++ (Armadillo)
- glmnet (R package)

## Key findings
- Combining linear models with random forests reduces prediction error by 6% on iris dataset  
  > sd(predict(rf_fit, iris_test)+lm_pred - iris_test$Sepal.Length)
[1] 0.3458326
- R's coordinate descent implementation has significant performance bottlenecks  
  > $by.total
                     total.time total.pct self.time self.pct
"beta_update"              1.06    100.00      0.00     0.00
- SAFE/STRONG rules enable efficient variable prefiltering in high-dimensional models  
  > |x_j^T y|/n > \lambda - \frac{||x_2|| ||y_2||}{n} \frac{\lambda_{\text{max}} - \lambda}{\lambda_{\text{max}}}
- C++ implementation achieves 10x speedup over pure R for coordinate descent  
  > template<typename ModelMatrixType, typename WeightMatrixType,
         typename ResponseType, typename BetaMatrixType>
- Elastic net regularization combines L1/L2 penalties for feature selection and shrinkage  
  > \min_{\hat{\beta}} ||W^{1/2} (y - g(X \hat \beta))||^2 + (1-\alpha) \frac{\lambda}{2} ||\hat \beta||^2 + \alpha \lambda ||\hat \beta||_1

## Applications
- statistical modeling
- high-dimensional data analysis

## References cited
- Explaining and Harnessing Adversarial Examples by Goodfellow et al.
- glmnet (R package)

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/michael_kane.md`](../wiki/speakers/michael_kane.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=80% (4/5)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__michael_kane&talk=2016__michael_kane).

