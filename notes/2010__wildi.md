---
type: Talk
title: Adapting the MDFA to Financial Trading
description: Adapting the Multivariate Direct Filter Approach (MDFA) for real-time signal extraction and algorithmic trading strategies.
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Wildi
speaker_slug: wildi
talk_type: Keynote
time_slot: "14:00 - 15:00"
file_format: ppt
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/MarkWildi.ppt"
file_local: "./_cache/files/2010/2010__wildi.ppt"
slug: 2010__wildi
status: archived
tags: [osqf, 2010, wildi, algorithmic_trading]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Adapting the MDFA to Financial Trading

_2010 · Wildi (IDP-ZHAW)_

**Headline:** Adapting the Multivariate Direct Filter Approach (MDFA) for real-time signal extraction and algorithmic trading strategies.

## Source
- File format: `ppt`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/MarkWildi.ppt>
- Local: `./_cache/files/2010/2010__wildi.ppt`
- Talk type: Keynote
- Time slot: 14:00 - 15:00

## Topics
- algorithmic trading
- MDFA
- real-time signal extraction
- tactical asset allocation

## Methods
- MDFA
- moving average (MA) filters
- bandpass filters

## Datasets used
- MSCI Emerging Markets
- SP500
- USRI (macroeconomic data)

## Code & tools
- R-package 'signalextraction'

## Key findings
- MDFA outperforms traditional moving average filters in real-time trading with faster response times.  
  > MDFA (blue) Faster
- Crossing rules in trading are essentially bandpass filters with small time delays.  
  > Crossing-rules are (an unnecessarily cumbersome way of implementing) bandpass filters
- MDFA-based strategies effectively avoid major recession drawdowns while maintaining returns.  
  > Damp or avoid all massive recession draw-downs effectively

## Applications
- algorithmic trading
- risk-averse investing
- macroeconomic forecasting

## References cited
- Mebane T. Faber (2006): 'A Quantitative Approach to Tactical Asset Allocation'

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- A Quantitative Approach to Tactical Asset Allocation. Mebane T. Faber (2007), *The Journal of Wealth Management*. <https://doi.org/10.3905/jwm.2007.674809>

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/wildi.md`](../wiki/speakers/wildi.md)
- [`topics/algorithmic_trading.md`](../wiki/topics/algorithmic_trading.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__wildi&talk=2010__wildi).

