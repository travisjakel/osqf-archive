---
type: Talk
title: "Trading the Untradable: Pricing Derivatives When Prices Are Not Observable"
description: Pricing derivatives on untradable assets like private equity funds using extended Black-Scholes models and factor decomposition
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Thomas Harte
speaker_slug: thomas_harte
talk_type: Talk
time_slot: "16:10 - 16:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/ThomasHarte.pdf"
file_local: "./_cache/files/2018/2018__thomas_harte.pdf"
slug: 2018__thomas_harte
status: archived
tags: [osqf, 2018, thomas_harte]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Trading the Untradable: Pricing Derivatives When Prices Are Not Observable

_2018 · Thomas Harte (University of Passau, Germany)_

**Headline:** Pricing derivatives on untradable assets like private equity funds using extended Black-Scholes models and factor decomposition

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/ThomasHarte.pdf>
- Local: `./_cache/files/2018/2018__thomas_harte.pdf`
- Talk type: Talk
- Time slot: 16:10 - 16:30

## Topics
- options on private equity funds
- incomplete markets
- derivative pricing
- factor models
- risk hedging

## Methods
- Black-Scholes model adaptation
- factor decomposition (β and α)
- cash-flow replication
- binomial tree pricing
- dynamic hedging

## Datasets used
*(none extracted)*

## Code & tools
*(none extracted)*

## Key findings
- Private equity returns can be decomposed into tradable factors (β) and non-spanned alpha (α)  
  > Returns can be decomposed into a component that can be replicated by traded factors (β) and an additional return premium (α) that is not spanned by publicly traded factors
- Aggregate private equity segment risks can be fully hedged using public assets  
  > The returns of the entire private-equity segment are fully spanned by traded assets, and the risks can be perfectly hedged by dynamically trading the public assets
- Alpha persists in private equity due to manager-specific factors  
  > Under full spanning, the risk of the private-equity segment is traded in the market, but the private-equity segment can still earn a positive alpha

## Applications
- options pricing on private equity indices
- risk management for alternative assets
- structured product design

## References cited
- see [1], [2], [3]

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Estimating Private Equity Returns from Limited Partner Cash Flows. Andrew Ang, Bingxu Chen, William N. Goetzmann et al. (2013). <https://doi.org/10.2139/ssrn.2356553> (free copy: <https://onlinelibrary.wiley.com/doi/pdfdirect/10.1111/jofi.12688>)
- The Alpha and Beta of Private Equity Investments. Axel Buchner (2015). <https://doi.org/10.2139/ssrn.2549705>
- The Valuation of Uncertain Income Streams and the Pricing of Options. Mark Rubinstein (1976), *The Bell Journal of Economics*. <https://doi.org/10.2307/3003264>

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/thomas_harte.md`](../wiki/speakers/thomas_harte.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__thomas_harte&talk=2018__thomas_harte).

