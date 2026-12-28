---
type: Talk
title: The Networks Of Firms Implied By The News
description: Extracting firm networks from news articles to address data scarcity in economic networks.
timestamp: "2026-12-28T00:00:00Z"
year: 2025
date: ~
speaker: Gustavo Schwenkler
speaker_slug: gustavo_schwenkler
talk_type: Lightning
time_slot: "10:12 - 10:19"
file_format: pdf
file_url: "https://www.osqf.org/archive/2025/GustavoSchwenkler.pdf"
file_local: "./_cache/files/2025/2025__gustavo_schwenkler.pdf"
slug: 2025__gustavo_schwenkler
status: archived
tags: [osqf, 2025, gustavo_schwenkler]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The Networks Of Firms Implied By The News

_2025 · Gustavo Schwenkler (Santa Clara University / Man Numeric)_

**Headline:** Extracting firm networks from news articles to address data scarcity in economic networks.

## Source
- File format: `pdf`
- URL: <https://www.osqf.org/archive/2025/GustavoSchwenkler.pdf>
- Local: `./_cache/files/2025/2025__gustavo_schwenkler.pdf`
- Talk type: Lightning
- Time slot: 10:12 - 10:19

## Topics
- firm networks
- natural language processing
- network analysis
- financial data extraction

## Methods
- Named Entity Recognition (spaCy in R)
- organization clustering
- CRSP database matching
- co-mention link detection

## Datasets used
- Reuters (2006-10 through 2013-11)
- NYT (1981-01 through 2023-12)

## Code & tools
- `spaCy`
- R

## Key findings
- Identified 40,000 links among 13,500 firms in NYT sample  
  > We identify 40,000 links among 13,500 firms in NYT sample
- Method achieved 96.48% precision and 48.94% recall in firm matching  
  > Precision (TP / (TP + FP ): 96.48% Recall (TP / (TP + FN ): 48.94%
- Network features predict aggregate defaults with statistically significant coefficients  
  > Centrality 0.042 (0.963) Interconnectivity 0.069 Adj. R2

## Applications
- predict aggregate outcomes
- predict returns among peers
- construct credit/supply chain networks

## References cited
- Acemoglu et al. (2012)
- Herskovic (2018)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Networks in Production: Asset Pricing Implications. Bernard Herskovic (2018), *The Journal of Finance*. <https://doi.org/10.1111/jofi.12684> (free copy: <https://red-files-public.s3.amazonaws.com/meetpapers/2015/paper_378.pdf>)
- The Network Origins of Aggregate Fluctuations. Daron Acemoglu, Vasco M. Carvalho, Asuman E. Ozdaglar et al. (2011). <https://doi.org/10.2139/ssrn.1947096> (free copy: <https://dspace.mit.edu/bitstream/1721.1/72578/1/Acemoglu_The%20Network.pdf>)

## See also
- [`years/2025.md`](../wiki/years/2025.md)
- [`speakers/gustavo_schwenkler.md`](../wiki/speakers/gustavo_schwenkler.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202025__gustavo_schwenkler&talk=2025__gustavo_schwenkler).

