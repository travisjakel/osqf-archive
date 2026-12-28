---
type: Talk
title: Tests for Robust versus Least Squares Factor Model Fits
description: Presentation on statistical tests comparing robust and least squares factor model fits in finance.
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Doug Martin
speaker_slug: doug_martin
talk_type: Lightning
time_slot: ~
file_format: pptx
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/DouglasMartin.pptx"
file_local: "./_cache/files/2014/2014__doug_martin.pptx"
slug: 2014__doug_martin
status: archived
tags: [osqf, 2014, doug_martin, factor_model_comparison]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Tests for Robust versus Least Squares Factor Model Fits

_2014 · Doug Martin (University of Washington)_

**Headline:** Presentation on statistical tests comparing robust and least squares factor model fits in finance.

## Source
- File format: `pptx`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/DouglasMartin.pptx>
- Local: `./_cache/files/2014/2014__doug_martin.pptx`
- Talk type: Lightning

## Topics
- factor model comparison
- robust regression
- statistical hypothesis testing
- financial econometrics

## Methods
- Hausman-type test (T1)
- Wald-type test (T2)
- robust regression techniques

## Datasets used
*(none extracted)*

## Code & tools
- R package 'robust'
- lsRobTest function

## Key findings
- T1 test (Hausman-type) showed p-value of 0.65, failing to reject normality assumption.  
  > T1  p-value = .65
- T2 test (Wald-type) showed p-values of 0.82, also failing to reject composite error distribution assumption.  
  > T2 p-values = .82
- lsRobTest function in 'robust' package implements both T1 and T2 tests for regression bias.  
  > New functions in package robust (Kjell Konis)... lsRobTest

## Applications
- financial risk modeling
- asset management
- regression diagnostics

## References cited
- Bailer, Maravina and Martin (2011)
- Maravina and Martin (2014) SSRN
- Hausman (1978)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Robust Betas In Asset Management. Heiko M. Bailer, Tatiana A. Maravina, R. Douglas Martin (2011), *Oxford Handbooks Online*. <https://doi.org/10.1093/oxfordhb/9780199553433.013.0011> (free copy: <http://dx.doi.org/10.2139/ssrn.4867150>)

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/doug_martin.md`](../wiki/speakers/doug_martin.md)
- [`topics/factor_model_comparison.md`](../wiki/topics/factor_model_comparison.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=0% (0/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__doug_martin&talk=2014__doug_martin).

