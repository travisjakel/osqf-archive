---
type: Talk
title: A Cointegration-Inspired Method for Large Scale Data
description: Using SVD for numerically stable cointegration analysis and large-scale data mining
timestamp: "2026-11-10T00:00:00Z"
year: 2012
date: ~
speaker: Lewis
speaker_slug: lewis
talk_type: Talk
time_slot: "15:50 - 16:10"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/BryanLewis.pdf"
file_local: "./_cache/files/2012/2012__lewis.pdf"
slug: 2012__lewis
status: archived
tags: [osqf, 2012, lewis, cointegration]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-11-10T19:30:53Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# A Cointegration-Inspired Method for Large Scale Data

_2012 · Lewis (Paradigm4)_

**Headline:** Using SVD for numerically stable cointegration analysis and large-scale data mining

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/BryanLewis.pdf>
- Local: `./_cache/files/2012/2012__lewis.pdf`
- Talk type: Talk
- Time slot: 15:50 - 16:10

## Topics
- cointegration
- SVD
- large-scale data analysis
- numerical stability

## Methods
- Singular Value Decomposition (SVD)
- IRLB algorithm
- Doornik's cointegration method

## Datasets used
*(none extracted)*

## Code & tools
- `irlba`
- R
- SVD subset selection

## Key findings
- Doornik's approach reliably detects numerical rank in large matrices  
  > Doornik's approach can reliably detect numerical rank of large matrices in the presence of ill-conditioned data.
- IRLB algorithm enables efficient partial SVD computation  
  > No! Note that many discussed computations require only partial SVDs. Use the IRLB algorithm

## Applications
- large-scale data analysis
- cointegration modeling

## References cited
- Doornik, J.A. and O'Brien, R.J. (2002). Numerically Stable Cointegration Analysis
- Gene Golub and Charles Van Loan, Matrix Computations

## See also
- [`years/2012.md`](../years/2012.md)
- [`speakers/lewis.md`](../speakers/lewis.md)
- [`topics/cointegration.md`](../topics/cointegration.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (2/2), source=ocr(paddle)*

