---
type: Talk
title: "TBA: Quantum Computing Update"
description: "Introducing qicR: Bridging R and Quantum Computing for Financial Applications"
timestamp: "2026-12-28T00:00:00Z"
year: 2023
date: ~
speaker: Jay Panchal
speaker_slug: jay_panchal
talk_type: Lightning
time_slot: "15:59 - 16:06"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/JayPanchal.pdf"
file_local: "./_cache/files/2023/2023__jay_panchal.pdf"
slug: 2023__jay_panchal
status: archived
tags: [osqf, 2023, jay_panchal, variational_quantum_eigensolver_vqe]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# TBA: Quantum Computing Update

_2023 · Jay Panchal_

**Headline:** Introducing qicR: Bridging R and Quantum Computing for Financial Applications

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/JayPanchal.pdf>
- Local: `./_cache/files/2023/2023__jay_panchal.pdf`
- Talk type: Lightning
- Time slot: 15:59 - 16:06

## Topics
- Quantum Computing Theory
- R Package Integration (qicR)
- Financial Applications of Quantum Computing
- Quantum Algorithms for Optimization
- Quantum Simulation in Finance

## Methods
- Variational Quantum Eigensolver (VQE)
- Quantum Amplitude Estimation (QAE)
- Monte Carlo Methods

## Datasets used
*(none extracted)*

## Code & tools
- `QuTip`
- `Qiskit`
- `Cirq`
- `OQpy`
- `PyQuil`
- `IQS`
- `Qrack`
- `XACC`
- staq/qpp
- `Reticulate`
- `Rcpp`
- `TensorFlow`
- `Julia`
- `Yao`
- `CuYao`
- Q#
- `Quirk`

## Key findings
- qicR enables R users to interface with quantum computing frameworks like Qiskit and QuTip  
  > Integration QuTip: Target to apply measurement/density operators to prepare for VQE
- VQE shows promise for portfolio optimization despite current hardware limitations  
  > QC application in prototype/demo stage, limitation on hardware even with VQE algorithm
- QAE provides quadratic speedup for Monte Carlo option pricing simulations  
  > Quantum Amplitude Estimator (QAE) - Speedup when sampling from distributions for simulation
- Adiabatic systems like D-Wave excel in financial optimization problems  
  > Nota Bene: The adiabatic/annealing solution from D-Wave here has significantly higher success

## Applications
- Portfolio Optimization
- Option Pricing
- Risk Management

## References cited
*(none extracted)*

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Portfolio Optimization of 40 Stocks Using the DWave Quantum Annealer. Jeffrey Cohen, Alex Khan, Clark Alexander (2020), *arXiv*. <https://arxiv.org/abs/2007.01430> (free copy: <https://arxiv.org/abs/2007.01430>)

## See also
- [`years/2023.md`](../wiki/years/2023.md)
- [`speakers/jay_panchal.md`](../wiki/speakers/jay_panchal.md)
- [`methods/variational_quantum_eigensolver_vqe.md`](../wiki/methods/variational_quantum_eigensolver_vqe.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (4/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202023__jay_panchal&talk=2023__jay_panchal).

