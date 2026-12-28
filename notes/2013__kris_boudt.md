---
type: Talk
title: Regime Switches in Volatility and Correlation of Financial Institutions
description: The talk presents regime-switching models for volatility and correlation in financial institutions using score-based dynamics and macro-financial variables.
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Kris Boudt
speaker_slug: kris_boudt
talk_type: Talk
time_slot: "16:05 - 16:25"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/KrisBoudt.pdf"
file_local: "./_cache/files/2013/2013__kris_boudt.pdf"
slug: 2013__kris_boudt
status: archived
tags: [osqf, 2013, kris_boudt, regime_switching_models]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Regime Switches in Volatility and Correlation of Financial Institutions

_2013 · Kris Boudt_

**Headline:** The talk presents regime-switching models for volatility and correlation in financial institutions using score-based dynamics and macro-financial variables.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/KrisBoudt.pdf>
- Local: `./_cache/files/2013/2013__kris_boudt.pdf`
- Talk type: Talk
- Time slot: 16:05 - 16:25

## Topics
- regime-switching models
- volatility forecasting
- correlation dynamics
- financial stability
- GAS/DySco models

## Methods
- GAS/DySco models
- Student t distribution
- Markov process for regime transitions
- score-based parameter updates
- equicorrelation assumption

## Datasets used
- 15 largest U.S. deposit banks (1994–2011)

## Code & tools
- `fGarch`
- `rugarch`
- R

## Key findings
- Standard GARCH models fail during regime transitions due to reliance on squared returns alone.  
  > X   Powerful technique, but using the squared demeaned return as the unique driver... has several drawbacks.
- Fat-tailed distributions downweight extreme returns' impact on volatility.  
  > X   ...fat-tailed distribution and hence avoids the overstatement of volatility after a once-off extreme return.
- Regime transition probabilities are linked to macro-financial variables like VIX and TED spread.  
  > X   Specify them as a function of macro-financial variables: VIX, TED spread...

## Applications
- financial stability analysis
- risk management
- regulatory modeling

## References cited
- Engle (1982)
- Bollerslev (1986)
- Haas et al (2004)
- Creal, Koopman, Lucas (2012)
- Harvey and Chakravarty (2008)
- Danielsson and Shin (2003)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Liquidity and leverage. Tobias Adrian, Hyun Song Shin (2010), *Journal of Financial Intermediation*. <https://doi.org/10.1016/j.jfi.2008.12.002> (free copy: <https://doi.org/10.2139/ssrn.1139857>)
- GENERALIZED AUTOREGRESSIVE SCORE MODELS WITH APPLICATIONS. Drew Creal, Siem Jan Koopman, André Lucas (2012), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.1279> (free copy: <https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/jae.1279>)
- Dynamic Equicorrelation. Robert Engle, Bryan Kelly (2012), *Journal of Business & Economic Statistics*. <https://doi.org/10.1080/07350015.2011.652048> (free copy: <https://archive.nyu.edu/bitstream/2451/27884/2/wpa08038.pdf>)
- A New Approach to Markov-Switching GARCH Models. M. Haas (2004), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbh020>
- Regime switching for dynamic correlations. Denis Pelletier (2006), *Journal of Econometrics*. <https://doi.org/10.1016/j.jeconom.2005.01.013>

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/kris_boudt.md`](../wiki/speakers/kris_boudt.md)
- [`topics/regime_switching_models.md`](../wiki/topics/regime_switching_models.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__kris_boudt&talk=2013__kris_boudt).

