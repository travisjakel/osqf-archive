---
type: Talk
title: Making the Transition from S-PLUS and S+Finmetrics and Using R in a Hedge Fund of Funds Environment
description: "Using R for hedge fund of funds risk management, including factor models and portfolio analysis"
timestamp: "2026-12-28T00:00:00Z"
year: 2009
date: ~
speaker: Eric Zivot
speaker_slug: eric_zivot
talk_type: ~
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2009/PresentationChicago24_04_2009.pdf"
file_local: "./_cache/files/2009/2009__eric_zivot.pdf"
slug: 2009__eric_zivot
status: archived
tags: [osqf, 2009, eric_zivot]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Making the Transition from S-PLUS and S+Finmetrics and Using R in a Hedge Fund of Funds Environment

_2009 · Eric Zivot (University of Washington)_

**Headline:** Using R for hedge fund of funds risk management, including factor models and portfolio analysis

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2009/PresentationChicago24_04_2009.pdf>
- Local: `./_cache/files/2009/2009__eric_zivot.pdf`

## Topics
- Hedge fund risk management
- Factor models
- R implementation in finance
- Portfolio variance decomposition
- Risk budgeting

## Methods
- Factor model risk measurement
- Variance decomposition
- Covariance matrix calculation
- Portfolio analysis with factor exposures

## Datasets used
- Altvest
- CISDM
- HedgeFund.net
- Lipper TASS
- CS/Tremont
- HFR

## Code & tools
- R
- `S-PLUS`
- S+FinMetrics

## Key findings
- HFoFs manage 20-30 portfolios with 30 funds each  
  > 20 to 30 portfolios of hedge funds - Typical portfolio size is 30 funds
- Hedge fund data has unequal histories and non-normal behavior  
  > Unequal histories - Non-normal behavior - Asymmetry (skewness) and fat tails (excess kurtosis)
- Factor models decompose variance into systematic and specific components  
  > var(R it ) = β' 1 var(F t )β 1 + var(ε it ) = β' 1 Σ F β 1 + σ 2 ε , i

## Applications
- Hedge fund of funds risk management
- Risk budgeting
- Portfolio analysis

## References cited
*(none extracted)*

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Estimation and decomposition of downside risk for portfolios with non-normal returns. Kris Boudt, Brian Peterson, Christophe Croux (2008), *The Journal of Risk*. <https://doi.org/10.21314/jor.2008.188> (free copy: <https://lirias.kuleuven.be/retrieve/059ab980-ab17-449a-aaa0-5a4edfd6cb9a>)
- Measuring Market Risk. Kevin Dowd (2005). <https://doi.org/10.1002/9781118673485>
- Factor-based, Non-parametric Risk Measurement Framework for Hedge Funds and Fund-of-Funds. T. R. J. Goodworth, C. M. Jones (2007), *The European Journal of Finance*. <https://doi.org/10.1080/13518470701322284>

## See also
- [`years/2009.md`](../wiki/years/2009.md)
- [`speakers/eric_zivot.md`](../wiki/speakers/eric_zivot.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202009__eric_zivot&talk=2009__eric_zivot).

