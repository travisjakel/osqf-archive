---
type: Talk
title: Modeling Low Default Credit Portfolios in R
description: Addressing challenges in estimating default probabilities for low-default portfolios using the most prudent principle.
timestamp: "2026-12-28T00:00:00Z"
year: 2011
date: ~
speaker: Yadav
speaker_slug: yadav
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/Yadav%2Bet%2Bal.pdf"
file_local: "./_cache/files/2011/2011__yadav.pdf"
slug: 2011__yadav
status: archived
tags: [osqf, 2011, yadav, credit_risk_modeling]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Modeling Low Default Credit Portfolios in R

_2011 · Yadav_

**Headline:** Addressing challenges in estimating default probabilities for low-default portfolios using the most prudent principle.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/Yadav%2Bet%2Bal.pdf>
- Local: `./_cache/files/2011/2011__yadav.pdf`
- Talk type: Lightning

## Topics
- credit risk modeling
- low-default portfolios
- probability of default (PD) estimation
- Basel II compliance
- statistical modeling limitations

## Methods
- most prudent principle
- upper confidence bounds estimation
- inter-temporal correlation matrix analysis
- asset value change modeling

## Datasets used
- correlation matrix with 5-year decay (100.00%->0.81%)

## Code & tools
- R

## Key findings
- Traditional statistical models are unreliable for LDPs due to insufficient historical data.  
  > Statistical models are largely dependent on the historical data and due to scarcity of such data result would be unreliable and sometimes wrong.
- The most prudent principle estimates PDs using upper confidence bounds while preserving rating grade orderings.  
  > The most prudent principle attempts to estimate with a degree of conservatism the maximum probability of default... guaranteeing at the same time a PD ordering that respects the differences in credit quality.
- Stressed scenarios show PDs exceeding 40% at 99.9% confidence for all grades.  
  > 99.9% confidence PD exceeds 40% for all grades, reaching as high as 81% (not shown because of scale) Stressed

## Applications
- capital requirement computation
- risk management for low-default portfolios

## References cited
- Pluto and Tasche methodology

## See also
- [`years/2011.md`](../wiki/years/2011.md)
- [`speakers/yadav.md`](../wiki/speakers/yadav.md)
- [`topics/credit_risk_modeling.md`](../wiki/topics/credit_risk_modeling.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202011__yadav&talk=2011__yadav).

