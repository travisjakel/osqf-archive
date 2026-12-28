---
type: Talk
title: Quantifying the Risk and Price Impact of Energy Policy Events on Natural Gas Markets Using R (with Soumya Kalra)
description: Quantifying how FERC policy events impact natural gas prices using Henry Hub futures and R-based event study analysis
timestamp: "2026-12-28T00:00:00Z"
year: 2015
date: ~
speaker: Vincenzo Giordano
speaker_slug: vincenzo_giordano
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/talk/VincenzoGiordano.pdf"
file_local: "./_cache/files/2015/2015__vincenzo_giordano.pdf"
slug: 2015__vincenzo_giordano
status: archived
tags: [osqf, 2015, vincenzo_giordano, event_study_analysis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Quantifying the Risk and Price Impact of Energy Policy Events on Natural Gas Markets Using R (with Soumya Kalra)

_2015 · Vincenzo Giordano_

**Headline:** Quantifying how FERC policy events impact natural gas prices using Henry Hub futures and R-based event study analysis

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/talk/VincenzoGiordano.pdf>
- Local: `./_cache/files/2015/2015__vincenzo_giordano.pdf`
- Talk type: Lightning

## Topics
- energy policy events
- natural gas markets
- risk quantification
- price impact analysis
- event study methodology
- statistical modeling

## Methods
- event study analysis
- OLS regression for normal returns
- t-tests for abnormal returns significance

## Datasets used
- Henry Hub future contracts (NG1-NG12) from NYMEX
- historical prices May 2010-May 2015

## Code & tools
- R

## Key findings
- Policy events (rule announcement/finalization/effectiveness) show measurable abnormal returns in natural gas contracts  
  > Average Abnormal Returns by Natural Gas contract for Effective events (abnormal returns) 0.4 0.2 0.0 -0.2 NG1 NG2...
- Shorter-dated contracts (NG1-NG3) exhibit higher volatility than longer-dated ones  
  > NG1: Standard Deviation 2.736 vs NG12: 1.446 (volatility summary statistics)
- T-statistics show significant abnormal returns for Effective events in multiple contracts  
  > T−test results for Average Abnormal Returns for Effective Event type (t−statistic) up to +4.0

## Applications
- energy risk management
- policy impact analysis

## References cited
*(none extracted)*

## See also
- [`years/2015.md`](../wiki/years/2015.md)
- [`speakers/vincenzo_giordano.md`](../wiki/speakers/vincenzo_giordano.md)
- [`methods/event_study_analysis.md`](../wiki/methods/event_study_analysis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202015__vincenzo_giordano&talk=2015__vincenzo_giordano).

