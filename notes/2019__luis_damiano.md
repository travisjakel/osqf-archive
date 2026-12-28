---
type: Talk
title: Augmenting Trading Systems with Hidden Markov Models using BayesHMM
description: Using Hidden Markov Models (HMM) with BayesHMM to extract latent states from noisy time series data in trading systems.
timestamp: "2026-12-28T00:00:00Z"
year: 2019
date: ~
speaker: Luis Damiano
speaker_slug: luis_damiano
talk_type: Talk
time_slot: "10:00 - 10:20"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/LuisDamiano.pdf"
file_local: "./_cache/files/2019/2019__luis_damiano.pdf"
slug: 2019__luis_damiano
status: archived
tags: [osqf, 2019, luis_damiano]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Augmenting Trading Systems with Hidden Markov Models using BayesHMM

_2019 · Luis Damiano (Iowa State University)_

**Headline:** Using Hidden Markov Models (HMM) with BayesHMM to extract latent states from noisy time series data in trading systems.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/LuisDamiano.pdf>
- Local: `./_cache/files/2019/2019__luis_damiano.pdf`
- Talk type: Talk
- Time slot: 10:00 - 10:20

## Topics
- Hidden Markov Models
- Bayesian inference
- Signal extraction in time series
- Trading system augmentation
- Latent state identification

## Methods
- Hidden Markov Models (HMM)
- BayesHMM
- Posterior predictive checks
- Stan (Bayesian inference)

## Datasets used
- CME 6B Futures Depth imbalance (2015-01-13 11:00:00 / 2015-01-13 11:09:55)

## Code & tools
- `BayesHMM`
- `Stan`
- `TCPDF`

## Key findings
- HMM can extract latent states from noisy time series data.  
  > Illustrate how to use a Hidden Markov Model to extract a sequence of latent states from a series of observations.
- The example dataset exhibits complex, non-iid structure with low signal-to-noise ratio.  
  > Overall, the series structure is ugly complex.
- Bayesian HMM (BayesHMM) enables rich interpretation and diagnostics.  
  > The model can be informed via priors. Mathematically tractable. Plethora of diagnostics.
- Posterior predictive checks validate model fit to data.  
  > Posterior predictive check: If the model fits, replicated data generated under the model should look similar to observed data.

## Applications
- Trading system augmentation
- Risk management (identifying risk states)
- Behavioral finance analysis

## References cited
- Cook et al. 2006
- Gabry et al. 2019
- Gelman et al. 2013
- Talts et al. 2018
- Carpenter et al. 2017

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Validating Bayesian Inference Algorithms with Simulation-Based Calibration. Sean Talts, Michael Betancourt, Daniel Simpson et al. (2018), *arXiv*. <https://arxiv.org/abs/1804.06788> (free copy: <https://arxiv.org/abs/1804.06788>)

## See also
- [`years/2019.md`](../wiki/years/2019.md)
- [`speakers/luis_damiano.md`](../wiki/speakers/luis_damiano.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202019__luis_damiano&talk=2019__luis_damiano).

