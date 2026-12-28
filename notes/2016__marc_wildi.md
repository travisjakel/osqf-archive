---
type: Talk
title: "Monitoring the US Economy: a System of Timely (Real-Time Daily Mixed-Frequency) Indicators"
description: Using mixed-frequency data in the frequency domain (MDFA) to create real-time daily macroeconomic indicators.
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Marc Wildi
speaker_slug: marc_wildi
talk_type: Talk
time_slot: "15:40 - 16:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/MarcWildi.pdf"
file_local: "./_cache/files/2016/2016__marc_wildi.pdf"
slug: 2016__marc_wildi
status: archived
tags: [osqf, 2016, marc_wildi, economic_indicators]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T21:34:42Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Monitoring the US Economy: a System of Timely (Real-Time Daily Mixed-Frequency) Indicators

_2016 · Marc Wildi (Zurich University of Applied Sciences)_

**Headline:** Using mixed-frequency data in the frequency domain (MDFA) to create real-time daily macroeconomic indicators.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/MarcWildi.pdf>
- Local: `./_cache/files/2016/2016__marc_wildi.pdf`
- Talk type: Talk
- Time slot: 15:40 - 16:00

## Topics
- economic indicators
- mixed-frequency data
- frequency-domain methods (MDFA)
- real-time monitoring
- macroeconomic analysis

## Methods
- Frequency-Domain Approach (MDFA)
- MSE optimization criterion
- log-returns data transformation

## Datasets used
- Quandl (FRED/GDP, FRED/ICSA, YAHOO/INDEX GSPC, FRED/UNRATE, FRED/PAYEMS, FRED/INDPRO)

## Code & tools
- R

## Key findings
- MDFA avoids explicit data interpolation by applying fractional shifts to low-frequency data.  
  > No explicit data-interpolation: ‘fractional’ shift applied to low-frequency data
- High-frequency real-time estimates are achieved by tracking targets on the high-frequency scale.  
  > Target is tracked on the high-frequency scale to obtain a high-frequency real-time estimate
- System of indicators detects recession signals through sub-series draw-downs and lead/lag patterns.  
  > System of indicators: draw-downs observed in all indicators

## Applications
- recession tracking
- macro-trading

## References cited
*(none extracted)*

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/marc_wildi.md`](../wiki/speakers/marc_wildi.md)
- [`topics/economic_indicators.md`](../wiki/topics/economic_indicators.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__marc_wildi&talk=2016__marc_wildi).

