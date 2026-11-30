---
type: Talk
title: "Transmuting Unequally-Spaced Data: A MIDAS Touch to Forecast Real GDP Growth"
description: Applying MIDAS regression to forecast real GDP growth in Brazil using mixed-frequency data
timestamp: "2026-11-10T00:00:00Z"
year: 2024
date: ~
speaker: Julia Ferreira
speaker_slug: julia_ferreira
talk_type: Talk
time_slot: "13:00 - 13:20"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2024/JuliaFerreira.pdf"
file_local: "./_cache/files/2024/2024__julia_ferreira.pdf"
slug: 2024__julia_ferreira
status: archived
tags: [osqf, 2024, julia_ferreira]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-11-10T19:30:53Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Transmuting Unequally-Spaced Data: A MIDAS Touch to Forecast Real GDP Growth

_2024 · Julia Ferreira_

**Headline:** Applying MIDAS regression to forecast real GDP growth in Brazil using mixed-frequency data

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2024/JuliaFerreira.pdf>
- Local: `./_cache/files/2024/2024__julia_ferreira.pdf`
- Talk type: Talk
- Time slot: 13:00 - 13:20

## Topics
- MIDAS regression
- GDP nowcasting
- mixed-frequency data analysis
- model comparison in econometrics
- Brazilian macroeconomic forecasting

## Methods
- MIDAS regression
- Almon lag polynomials
- restricted MIDAS
- unrestricted U-MIDAS
- MSE ratio evaluation
- Diebold-Mariano test

## Datasets used
- IBC-Br
- retail sales
- amplified retail sales
- monetary base

## Code & tools
*(none extracted)*

## Key findings
- Restricted MIDAS with normalized exponential Almon lags outperformed AR(1) and U-MIDAS in MSE ratios for IBC-Br data  
  > restricted MIDAS with a normalized exponential Almon lag polynomial beats the benchmark when employing IBC-Br
- IBC-Br provided statistically superior MIDAS specifications via DM-test  
  > only the IBC-BR provides a statistically superior MIDAS specification (DM-test)
- Restricted MIDAS weighting scheme showed decay after 12th lag with minimal parameter proliferation  
  > Most weights peak on the first lags and then decay smoothly with almost no mass after the 12th lag

## Applications
- GDP nowcasting
- macroeconomic forecasting
- policy analysis

## References cited
- Ghysels, Santa-Clara, Valkanov (2002)
- Foroni, Marcellino, Schumacher (2015)
- Clements, Galvão (2008)
- Bernanke, Boivin (2003)
- Zuanazzi, Ziegelmann (2014)

## See also
- [`years/2024.md`](../years/2024.md)
- [`speakers/julia_ferreira.md`](../speakers/julia_ferreira.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

