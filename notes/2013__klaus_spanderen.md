---
type: Talk
title: R/QuantLib Integration
description: "Presentation on integrating R with QuantLib for quantitative finance using SWIG, Rcpp, and RInside."
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Klaus Spanderen
speaker_slug: klaus_spanderen
talk_type: Talk
time_slot: "13:40 - 14:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/KlausSpanderen.pdf"
file_local: "./_cache/files/2013/2013__klaus_spanderen.pdf"
slug: 2013__klaus_spanderen
status: archived
tags: [osqf, 2013, klaus_spanderen]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# R/QuantLib Integration

_2013 · Klaus Spanderen_

**Headline:** Presentation on integrating R with QuantLib for quantitative finance using SWIG, Rcpp, and RInside.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/KlausSpanderen.pdf>
- Local: `./_cache/files/2013/2013__klaus_spanderen.pdf`
- Talk type: Talk
- Time slot: 13:40 - 14:00

## Topics
- R/QuantLib integration
- quantitative finance libraries
- interoperability between R and C++

## Methods
- SWIG interface layer
- Rcpp integration
- RInside embedding
- Quasi-Monte-Carlo with Brownian Bridges
- stochastic volatility model calibration

## Datasets used
*(none extracted)*

## Code & tools
- R
- C++
- `QuantLib`
- `SWIG`
- `Rcpp`
- `RInside`
- `RQuantLib`
- `inline`
- `Boost`

## Key findings
- QuantLib's SWIG interface enables R integration via generated glue code.  
  > The SWIG tool will generate the glue code between C++ and the target languages.
- Rcpp simplifies C++ code integration in R with STL-like data exchange.  
  > Data exchange between R and C++ is simple, flexible and supports STL-like idioms.
- RQuantLib package exposes QuantLib functionality to R using Rcpp.  
  > RQuantLib is the easiest way to start with QuantLib in R.
- Brownian Bridges improve Quasi-Monte-Carlo efficiency for high-dimensional problems.  
  > Brownian Bridges are a useful tool to use Quasi-Monte-Carlo methods for high dimensional problems.

## Applications
- option pricing
- risk management
- model calibration

## References cited
- Accelerating Exotic Option Pricing and Model Calibration Using GPUs, Bernemann et al (WHPCF 2010)
- More Mathematical Finance, Mark Joshi

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Accelerating Exotic Option Pricing and Model Calibration Using GPUs. André Bernemann, Ralph Schreyer, Klaus Spanderen (2011), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.1753596>

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/klaus_spanderen.md`](../wiki/speakers/klaus_spanderen.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (4/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__klaus_spanderen&talk=2013__klaus_spanderen).

