---
type: Talk
title: Identifying Recessions in Real-Time Using Time-Freq. Functional Models
description: Time-frequency functional models for identifying and predicting economic recessions in real-time using NASDAQ data and macroeconomic indicators
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: David Matteson
speaker_slug: david_matteson
talk_type: Talk
time_slot: "10:09 - 10:29"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/DavidMatteson.pdf"
file_local: "./_cache/files/2014/2014__david_matteson.pdf"
slug: 2014__david_matteson
status: archived
tags: [osqf, 2014, david_matteson]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Identifying Recessions in Real-Time Using Time-Freq. Functional Models

_2014 · David Matteson (Cornell University)_

**Headline:** Time-frequency functional models for identifying and predicting economic recessions in real-time using NASDAQ data and macroeconomic indicators

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/DavidMatteson.pdf>
- Local: `./_cache/files/2014/2014__david_matteson.pdf`
- Talk type: Talk
- Time slot: 10:09 - 10:29

## Topics
- time-frequency analysis
- economic recession prediction
- Bayesian modeling
- dimension reduction
- EOFs/Karhunen-Loeve
- SSVS variable selection

## Methods
- short-time Fourier transform (STFT)
- Karhunen-Loeve expansion (EOFs)
- Stochastic Search Variable Selection (SSVS)
- Bayesian probit model
- mixed data frequency (MIDAS) modeling

## Datasets used
- NASDAQ index daily log returns
- FFR (federal funds rate)
- CPI (consumer price index)
- UNEMP (unemployment rate)
- GDP (gross domestic product)
- GDI (gross domestic income)
- IP (industrial production)
- SPREAD (Treasury yield spread)

## Code & tools
- R (e1071 package)
- R (RSEIS package)

## Key findings
- First 40 EOFs explain 95% of spectrogram variation  
  > first 10 EOFs & 40 EOFs explained 85% & 95% variation
- SSVS identified T-F covariates as recession predictors  
  > Which remaining EOFs are useful in identifying & predicting periods of recession
- Model with T-F covariates achieved 92.66% AUROC for nowcasting  
  > M5: ... AUROC .9266
- Macroeconomic indicators alone had 97.43% AUROC for nowcasting  
  > M1: ... AUROC .9743

## Applications
- recession identification
- economic forecasting
- real-time policy monitoring

## References cited
- Holan et al. (2012)
- George and McCulloch (1993, 1997)
- Albert and Chib (1993)
- Papoulis (1965)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Modeling Complex Phenotypes: Generalized Linear Models Using Spectrogram Predictors of Animal Communication Signals. Scott H. Holan, Christopher K. Wikle, Laura E. Sullivan‐Beckers et al. (2009), *Biometrics*. <https://doi.org/10.1111/j.1541-0420.2009.01331.x>
- Polynomial nonlinear spatio‐temporal integro‐difference equation models. Christopher K. Wikle, Scott H. Holan (2011), *Journal of Time Series Analysis*. <https://doi.org/10.1111/j.1467-9892.2011.00729.x>
- Low-Rank Representations for Spatial Processes. Christopher Wikle (2010), *Chapman & Hall/CRC Handbooks of Modern Statistical Methods*. <https://doi.org/10.1201/9781420072884-c8>
- Ecological Prediction With Nonlinear Multivariate Time-Frequency Functional Data Models. Wen-Hsi Yang, Christopher K. Wikle, Scott H. Holan et al. (2013), *Journal of Agricultural, Biological, and Environmental Statistics*. <https://doi.org/10.1007/s13253-013-0142-1>

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/david_matteson.md`](../wiki/speakers/david_matteson.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__david_matteson&talk=2014__david_matteson).

