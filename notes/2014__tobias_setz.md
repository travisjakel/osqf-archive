---
type: Talk
title: "BCP Stability Analytics: New Directions in Tactical Asset Management"
description: BCP Stability Analytics applies Bayesian change point methods to improve tactical asset management through volatility reduction and drawdown minimization.
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Tobias Setz
speaker_slug: tobias_setz
talk_type: Talk
time_slot: "12:10 - 12:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/TobiasSetz.pdf"
file_local: "./_cache/files/2014/2014__tobias_setz.pdf"
slug: 2014__tobias_setz
status: archived
tags: [osqf, 2014, tobias_setz]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# BCP Stability Analytics: New Directions in Tactical Asset Management

_2014 · Tobias Setz (Swiss Federal Institute of Technology (ETH) and Record Currency Management)_

**Headline:** BCP Stability Analytics applies Bayesian change point methods to improve tactical asset management through volatility reduction and drawdown minimization.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/TobiasSetz.pdf>
- Local: `./_cache/files/2014/2014__tobias_setz.pdf`
- Talk type: Talk
- Time slot: 12:10 - 12:30

## Topics
- Bayesian Change Point (BCP) Analysis
- Tactical Asset Management
- Volatility Reduction
- Drawdown Minimization
- FX and Equities Applications
- Stability Analytics

## Methods
- Bayesian Change Point (BCP) method
- Product Partition Models
- Sliding Window Analysis
- Bayesian inference

## Datasets used
- G10 currency pairs monthly carry trade returns (1988-2009)
- EM currency pairs monthly surprise returns (1998-2009)

## Code & tools
- `bcp`
- `fAssets`
- `fBasics`
- `fMultivar`
- `foreach`
- `fPortfolio`
- `ggplot2`
- R Shiny
- `Rmerics`

## Key findings
- BCP method increases returns while reducing market exposure  
  > Returns kept by the BCP method are increased and at the same time reduce the exposure to the market.
- BCP identifies changing market dynamics through posterior probabilities  
  > The posterior probability (~p ) describes the probability that the dynamics (µ) have changed.
- BCP results show improved mean returns with lower volatility  
  > The G10 carry trade returns have a mean of 31 basis points... sd = −0.023

## Applications
- Tactical Asset Management
- Volatility Reduction
- Drawdown Minimization
- Portfolio Optimization Signal Generation

## References cited
- Markowitz (1952) Portfolio Selection
- Barry & Hartigan (1993) Bayesian Change Point Analysis
- Erdman & Emerson (2008) Bayesian Change Point for Microarray Data
- Würtz et al. (2010) Computational Finance Conference

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- A Bayesian Analysis for Change Point Problems. Daniel Barry, J. A. Hartigan (1993), *Journal of the American Statistical Association*. <https://doi.org/10.1080/01621459.1993.10594323>
- A fast Bayesian change point analysis for the segmentation of microarray data. Chandra Erdman, John W. Emerson (2008), *Bioinformatics*. <https://doi.org/10.1093/bioinformatics/btn404> (free copy: <https://academic.oup.com/bioinformatics/article-pdf/24/19/2143/49050810/bioinformatics_24_19_2143.pdf>)
- Portfolio Selection. Harry Markowitz (1952), *The Journal of Finance*. <https://doi.org/10.2307/2975974>

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/tobias_setz.md`](../wiki/speakers/tobias_setz.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__tobias_setz&talk=2014__tobias_setz).

