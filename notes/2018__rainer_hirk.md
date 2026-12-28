---
type: Talk
title: A Credit Risk Application of Multivariate Ordinal Regression Models using the R package mvord
description: Application of multivariate ordinal regression models for credit risk analysis using the R package mvord.
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Rainer Hirk
speaker_slug: rainer_hirk
talk_type: Talk
time_slot: "13:15 - 13:35"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/RainerHirk.pdf"
file_local: "./_cache/files/2018/2018__rainer_hirk.pdf"
slug: 2018__rainer_hirk
status: archived
tags: [osqf, 2018, rainer_hirk, credit_risk_modeling]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# A Credit Risk Application of Multivariate Ordinal Regression Models using the R package mvord

_2018 · Rainer Hirk_

**Headline:** Application of multivariate ordinal regression models for credit risk analysis using the R package mvord.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/RainerHirk.pdf>
- Local: `./_cache/files/2018/2018__rainer_hirk.pdf`
- Talk type: Talk
- Time slot: 13:15 - 13:35

## Topics
- credit risk modeling
- ordinal regression
- R package mvord
- correlated data analysis

## Methods
- multivariate ordinal regression
- pairwise likelihood estimation
- cor_general error structure
- cor_ar1 error structure
- mvlogit link function
- mvprobit link function

## Datasets used
- Compustat North America© Ratings File
- Moody’s Default & Recovery Database©
- Fitch Rating Services
- UCLA-LoPucki Bankruptcy Research Database
- Mergent FISD©
- CRSP

## Code & tools
- mvord R package
- mvlogit()
- mvprobit()
- cor_general()
- cor_ar1()

## Key findings
- The mvord package handles correlated ordinal data from multiple raters with serial dependence.  
  > Multiple correlated ratings assigned by different raters to one firm at the same point in time.
- The model uses latent variables with covariate-dependent error structures to capture associations.  
  > The association between the Yi’s is captured by a multivariate structure imposed on the latent variables.
- Threshold constraints and coefficient constraints are implemented for model flexibility.  
  > Constraints on the threshold and coefficient parameters can be set.
- The model was applied to S&P, Moody’s, and Fitch ratings data with financial covariates.  
  > Long-term issuer credit ratings assigned by S&P, Moody’s and Fitch for US companies

## Applications
- credit rating analysis
- default prediction
- risk management

## References cited
- McNeil et al., 2015
- Blume et al., 1998
- Alp, 2013
- Baghai et al., 2014
- Shumway, 2001
- Tian et al., 2015

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Pairwise likelihood inference for multivariate ordinal responses with applications to customer satisfaction. Euloge Clovis Kenne Pagui, Antonio Canale (2015), *Applied Stochastic Models in Business and Industry*. <https://doi.org/10.1002/asmb.2147> (free copy: <https://iris.unito.it/bitstream/2318/1564327/1/KenneCanale_preprint.pdf>)
- Variable selection and corporate bankruptcy forecasts. Shaonan Tian, Yan Yu, Hui Guo (2015), *Journal of Banking & Finance*. <https://doi.org/10.1016/j.jbankfin.2014.12.003>
- Forecasting Bankruptcy More Accurately: A Simple Hazard Model. Tyler Shumway (2001), *The Journal of Business*. <https://doi.org/10.1086/209665> (free copy: <https://doi.org/10.2139/ssrn.171436>)
- A comparison of the maximum simulated likelihood and composite marginal likelihood estimation approaches in the context of the multivariate ordered-response model. Chandra R. Bhat, Cristiano Varin, Nazneen Ferdous (2010), *Advances in Econometrics*. <https://doi.org/10.1108/s0731-9053(2010)0000026007>
- The Declining Credit Quality of U.S. Corporate Debt: Myth or Reality? Marshall E. Blume, Felix Lim, A. Craig Mackinlay (1998), *The Journal of Finance*. <https://doi.org/10.1111/0022-1082.00057>
- Structural Shifts in Credit Rating Standards. Aysun Alp (2013), *The Journal of Finance*. <https://doi.org/10.1111/jofi.12070> (free copy: <https://doi.org/10.2139/ssrn.1967469>)

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/rainer_hirk.md`](../wiki/speakers/rainer_hirk.md)
- [`topics/credit_risk_modeling.md`](../wiki/topics/credit_risk_modeling.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__rainer_hirk&talk=2018__rainer_hirk).

