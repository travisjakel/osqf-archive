---
type: Talk
title: Towards Terrabytes of TAQ
description: "Handling terabyte-scale TAQ data using R's bigmemory package for financial analysis"
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Emerson
speaker_slug: emerson
talk_type: Lightning
time_slot: "14:30 - 14:42"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Emerson%2BKane.pdf"
file_local: "./_cache/files/2012/2012__emerson.pdf"
slug: 2012__emerson
status: archived
tags: [osqf, 2012, emerson]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Towards Terrabytes of TAQ

_2012 · Emerson (Yale University)_

**Headline:** Handling terabyte-scale TAQ data using R's bigmemory package for financial analysis

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Emerson%2BKane.pdf>
- Local: `./_cache/files/2012/2012__emerson.pdf`
- Talk type: Lightning
- Time slot: 14:30 - 14:42

## Topics
- big data in finance
- R programming
- high-frequency trading data
- memory management

## Methods
- big.matrix data structures
- parallel processing with foreach/doMC
- disk-backed data storage

## Datasets used
- Wharton TAQ daily 2010

## Code & tools
- `bigmemory`
- `bigtabulate`
- `biganalytics`
- `foreach`
- `doMC`
- R

## Key findings
- Standard R data frames cannot handle TAQ data due to memory constraints  
  > R itself is incapable of storing a single column of this data set in a single vector
- Processing a single day of TAQ data can require 6.5 GB RAM and take minutes  
  > peak memory usage during read.csv() 2.7 GB 6.5 GB waiting during the read.csv() 90 seconds a few minutes
- Big.matrix enables analysis of 6.38 billion rows across 6500 tickers  
  > ∼ 500 250 GB big.matrix of integer values (∼ 6 6.38 billion rows, 10 columns)

## Applications
- financial text analysis
- high-frequency trading research
- large-scale data processing

## References cited
- R Core team
- Dirk Eddelbuettel
- John Chambers

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/emerson.md`](../wiki/speakers/emerson.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__emerson&talk=2012__emerson).

