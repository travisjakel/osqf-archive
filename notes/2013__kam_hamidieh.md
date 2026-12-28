---
type: Talk
title: Recovering Risk Neutral Density from Traded Options Using R
description: "The RND package extracts risk neutral density from traded options, revealing market participants' expectations (with VIX as a special case)."
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Kam Hamidieh
speaker_slug: kam_hamidieh
talk_type: Lightning
time_slot: "16:26 - 16:38"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/KamHamidieh.pdf"
file_local: "./_cache/files/2013/2013__kam_hamidieh.pdf"
slug: 2013__kam_hamidieh
status: archived
tags: [osqf, 2013, kam_hamidieh]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Recovering Risk Neutral Density from Traded Options Using R

_2013 · Kam Hamidieh (Cal State Univ Fullerton & Zoolytics LLC)_

**Headline:** The RND package extracts risk neutral density from traded options, revealing market participants' expectations (with VIX as a special case).

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/KamHamidieh.pdf>
- Local: `./_cache/files/2013/2013__kam_hamidieh.pdf`
- Talk type: Lightning
- Time slot: 16:26 - 16:38

## Topics
- Risk Neutral Density (RND)
- options pricing
- non-parametric estimation
- R programming
- financial modeling

## Methods
- non-parametric estimator
- single lognormal (Black-Scholes-Merton)
- generalized beta
- mixture of lognormals
- MOE (Mother Of all Extractions)

## Datasets used
- calls-2013-04-19.txt
- puts-2013-04-19.txt

## Code & tools
- `RND`
- `read.table`
- `MOE`
- R

## Key findings
- The RND package extracts probability density implied by market options  
  > Extracts the probability density implied by market options
- MOE provides a practical implementation for density extraction  
  > MOE (Mother Of all Extractions) for practitioners
- Density analysis reveals kurtosis and skewness insights  
  > Kurtosis, skewness, etc can be computed

## Applications
- Research
- Trading

## References cited
- "Recovering an Asset’s Implied PDF from Option Prices: An Application to Crude Oil during the Gulf Crisis" by W. R. Melick and C. P. Thomas, Journal of Financial and Quantitative Analysis, Vol. 32, No. 1 (Mar., 1997), pp. 91-115

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Recovering an Asset's Implied PDF from Option Prices: An Application to Crude Oil during the Gulf Crisis. William R. Melick, Charles P. Thomas (1997), *The Journal of Financial and Quantitative Analysis*. <https://doi.org/10.2307/2331318> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=8311>)

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/kam_hamidieh.md`](../wiki/speakers/kam_hamidieh.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__kam_hamidieh&talk=2013__kam_hamidieh).

