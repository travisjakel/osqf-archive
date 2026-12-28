---
type: Talk
title: Forecast Combinations in R using the ForecastComb Package
description: The ForecastComb R package improves forecast accuracy through combination methods like OLS and simple averaging.
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Eran Raviv
speaker_slug: eran_raviv
talk_type: Talk
time_slot: "09:35 - 09:55"
file_format: html
file_url: "https://web.archive.org/web/20180904220806/http://past.rinfinance.com/agenda/2018/EranRaviv/"
file_local: "./_cache/files/2018/2018__eran_raviv.html"
slug: 2018__eran_raviv
status: archived
tags: [osqf, 2018, eran_raviv]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Forecast Combinations in R using the ForecastComb Package

_2018 · Eran Raviv_

**Headline:** The ForecastComb R package improves forecast accuracy through combination methods like OLS and simple averaging.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20180904220806/http://past.rinfinance.com/agenda/2018/EranRaviv/>
- Local: `./_cache/files/2018/2018__eran_raviv.html`
- Talk type: Talk
- Time slot: 09:35 - 09:55

## Topics
- forecast combination
- R packages
- statistical forecasting

## Methods
- OLS combination
- simple averaging
- RMSE evaluation
- complete subset regressions

## Datasets used
*(none extracted)*

## Code & tools
- R
- `ForecastComb`

## Key findings
- Simple averaging of forecasts can outperform individual models  
  > …combining multiple forecasts leads to increased forecast accuracy. In many cases one can make dramatic performance improvements by simply averaging the forecasts.
- OLS combination outperforms simple averaging in test RMSE  
  > formatC(OLSA$Accuracy_Test[,"RMSE"]/1000)
> [1] "0.6715"
- Simple average test RMSE was 0.7823 vs OLS 0.6715  
  > formatC(SA$Accuracy_Test[,"RMSE"]/1000)
> [1] "0.7823"
- Forecast combination methods include inverse rank and eigenvector approaches  
  > Accuracy-based (Inverse) Rank. (Inverse) RMSE. Eigenvector approach.

## Applications
- time series forecasting
- hierarchical time series
- density forecast combination

## References cited
- Forecasting: Principles and Practice. Rob J Hyndman and George Athanasopoulos
- Cheng Hsiao and Shui Ki Wan. Is there an optimal forecast combination? JOE, 178:294-309, 2014
- Elliott, G.; Gargano, A. & Timmermann, A. Complete subset regressions Journal of Econometrics, Elsevier, 2013
- Hashem Pesaran and Andreas Pick (2011) "Forecast combination across estimation windows" Journal of Business & Economic Statistics, 29(2) 307-318
- Anne Sofie Jore, James Mitchell, and Shaun P Vahey. Combining forecast densities from vars with uncertain instabilities. Journal of Applied Econometrics, 25(4):621-634, 2010

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Combining forecast densities from VARs with uncertain instabilities. Anne Sofie Jore, James Mitchell, Shaun P. Vahey (2010), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.1162> (free copy: <https://niesr.ac.uk/sites/default/files/publications/250309_122606_0.pdf>)
- Is there an optimal forecast combination? Cheng Hsiao, Shui Ki Wan (2014), *Journal of Econometrics*. <https://doi.org/10.1016/j.jeconom.2013.11.003>
- Complete subset regressions. Graham Elliott, Antonio Gargano, Allan Timmermann (2013), *Journal of Econometrics*. <https://doi.org/10.1016/j.jeconom.2013.04.017> (free copy: <https://escholarship.org/content/qt1st3n7z7/qt1st3n7z7.pdf?t=osxb70>)
- Forecast Combination Across Estimation Windows. M. Hashem Pesaran, Andreas Pick (2011), *Journal of Business & Economic Statistics*. <https://doi.org/10.1198/jbes.2010.09018> (free copy: <https://www.tandfonline.com/doi/abs/10.1198/jbes.2010.09018>)

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/eran_raviv.md`](../wiki/speakers/eran_raviv.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (4/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__eran_raviv&talk=2018__eran_raviv).

