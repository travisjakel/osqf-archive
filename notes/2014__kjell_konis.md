---
type: Talk
title: The FlexBayes Package
description: The FlexBayes Package is an R package implementing Bayesian hierarchical models via C++ MCMC for computational finance and risk management
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Kjell Konis
speaker_slug: kjell_konis
talk_type: Lightning
time_slot: "16:22 - 16:34"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/KjellKonis.pdf"
file_local: "./_cache/files/2014/2014__kjell_konis.pdf"
slug: 2014__kjell_konis
status: archived
tags: [osqf, 2014, kjell_konis, bayesian_statistics]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The FlexBayes Package

_2014 · Kjell Konis (University of Washington)_

**Headline:** The FlexBayes Package is an R package implementing Bayesian hierarchical models via C++ MCMC for computational finance and risk management

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/KjellKonis.pdf>
- Local: `./_cache/files/2014/2014__kjell_konis.pdf`
- Talk type: Lightning
- Time slot: 16:22 - 16:34

## Topics
- Bayesian statistics
- hierarchical modeling
- MCMC algorithms
- R package development

## Methods
- Bayesian hierarchical linear mixed models (bhlm)
- Bayesian hierarchical Poisson mixed models (bhpm)
- Bayesian hierarchical binomial mixed models (bhbm)
- Markov Chain Monte Carlo (MCMC)

## Datasets used
*(none extracted)*

## Code & tools
- R
- `FlexBayes`
- `coda`
- `R-Forge`

## Key findings
- FlexBayes implements Bayesian hierarchical models with multiple prior distributions  
  > Parameter Supported prior distributions α, γ normal, t, non-informative (flat) σj2 inverse chi-squared, uniform shrinkage, non-informative power, DuMouchel
- The package supports three types of hierarchical mixed models  
  > Provides functions for fitting the following models bhlm Hierarchical linear mixed model bhpm Hierarchical Poisson mixed model bhbm Hierarchical binomial (logistic) mixed model
- FlexBayes can fit Bayesian linear models with both informative and non-informative priors  
  > Fit the Bayes linear model with non-informative priors > bhlm(rt ˜ rmt, data = df)

## Applications
- computational finance
- risk management

## References cited
- Gelman et. al. 2004
- Scherer & Martin 2005

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Introduction to Modern Portfolio optimization with NUOPT and S-PLUS. Bernd Scherer, R. Douglas Martin (2005). <https://doi.org/10.1007/978-0-387-27586-4>

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/kjell_konis.md`](../wiki/speakers/kjell_konis.md)
- [`topics/bayesian_statistics.md`](../wiki/topics/bayesian_statistics.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__kjell_konis&talk=2014__kjell_konis).

