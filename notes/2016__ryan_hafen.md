---
type: Talk
title: Interactively Exploring Financial Trades in R
description: "This talk presents methods for interactive analysis of high-frequency financial trade data using R, focusing on the NxCore dataset and the Tessera big data platform."
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Ryan Hafen
speaker_slug: ryan_hafen
talk_type: Talk
time_slot: "14:25 - 14:45"
file_format: html
file_url: "http://slides.com/hafen/rinfinance2016#/"
file_local: "./_cache/files/2016/2016__ryan_hafen.html"
slug: 2016__ryan_hafen
status: archived
tags: [osqf, 2016, ryan_hafen, cointegration_analysis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Interactively Exploring Financial Trades in R

_2016 · Ryan Hafen (Hafen Consulting, LLC and Purdue University)_

**Headline:** This talk presents methods for interactive analysis of high-frequency financial trade data using R, focusing on the NxCore dataset and the Tessera big data platform.

## Source
- File format: `html`
- URL: <http://slides.com/hafen/rinfinance2016#/>
- Local: `./_cache/files/2016/2016__ryan_hafen.html`
- Talk type: Talk
- Time slot: 14:25 - 14:45

## Topics
- high-frequency trading data analysis
- interactive visualization
- big data processing in R
- financial anomaly detection

## Methods
- cointegration analysis
- windowed realized volatility
- outlier detection
- data rolling up to construct order books

## Datasets used
- NxCore trade data (1.25 billion records)
- Nanex NxCore database sample

## Code & tools
- `rbokeh`
- `Tessera`
- `datadr`
- `RHIPE`
- `SparkR`

## Key findings
- The NxCore R package handles trade data complexities like out-of-order trades and message resolution.  
  > Resolve flags to meaningful messages Handle out of order trades / cancellations / insertions
- Tessera enables R-based analysis of terabyte-scale financial data without leaving R.  
  > Stay in R regardless of size of data Be able to use all methods available in R regardless of size of data
- rbokeh was developed as a new interactive visualization tool for financial data exploration.  
  > New general-purpose interactive plotting library: rbokeh (hafen.github.io/rbokeh)

## Applications
- flash crash identification
- trading halt characterization
- pump and dump scheme detection
- systemic risk analysis via cointegration

## References cited
- Tessera: http://tessera.io
- rbokeh: http://hafen.github.io/rbokeh

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/ryan_hafen.md`](../wiki/speakers/ryan_hafen.md)
- [`methods/cointegration_analysis.md`](../wiki/methods/cointegration_analysis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__ryan_hafen&talk=2016__ryan_hafen).

