---
type: Talk
title: Private Equity Performance Analytics Implemented in R
description: "Private equity performance analysis using R, focusing on IRR calculation, PME benchmarks, and Direct Alpha method."
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Karl Polen
speaker_slug: karl_polen
talk_type: Lightning
time_slot: "10:30 - 11:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/KarlPolen.pdf"
file_local: "./_cache/files/2014/2014__karl_polen.pdf"
slug: 2014__karl_polen
status: archived
tags: [osqf, 2014, karl_polen]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Private Equity Performance Analytics Implemented in R

_2014 · Karl Polen_

**Headline:** Private equity performance analysis using R, focusing on IRR calculation, PME benchmarks, and Direct Alpha method.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/KarlPolen.pdf>
- Local: `./_cache/files/2014/2014__karl_polen.pdf`
- Talk type: Lightning
- Time slot: 10:30 - 11:00

## Topics
- Private equity performance analysis
- IRR calculation challenges
- PME benchmarks
- Direct Alpha method

## Methods
- Kaplan Schoar PME (KSPME)
- Direct Alpha calculation
- IRR polynomial root solving

## Datasets used
*(none extracted)*

## Code & tools
- `uniroot`
- `polyroot`
- R
- github.com/karlpolen/pme-calcs

## Key findings
- Traditional IRR calculations for PE are not comparable to public market TWR due to cash flow timing differences.  
  > IRRs calculated on PE cash flows are not comparable to time weighted returns ('TWR') on public markets investments
- KSPME compares PE performance to public markets by adjusting cash flows to a dividend-adjusted index.  
  > the numerator is the wealth you have from the distributions you receive from a PE as if invested in the public market index
- Direct Alpha converts KSPME outperformance into an annualized return measure.  
  > Direct Alpha is calculated as the IRR of a time series constructed by combining the future value adjusted calls

## Applications
- Private equity performance benchmarking
- Public market equivalent analysis

## References cited
- Oleg Gredil et al. (SSRN 2014)
- Kaplan and Schoar (Journal of Finance 2005)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Benchmarking Private Equity: The Direct Alpha Method. Oleg Gredil, Barry E Griffiths, Rüdiger Stucke (2014). <https://doi.org/10.2139/ssrn.2403521>

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/karl_polen.md`](../wiki/speakers/karl_polen.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__karl_polen&talk=2014__karl_polen).

