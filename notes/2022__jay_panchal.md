---
type: Talk
title: "qicR: Quantum Information & Computation in R - Bringing quantum computing to the R ecosystem"
description: "Introducing qicR: An R package for quantum computing, with applications in finance and optimization"
timestamp: "2026-12-28T00:00:00Z"
year: 2022
date: ~
speaker: Jay Panchal
speaker_slug: jay_panchal
talk_type: Talk
time_slot: "16:05 - 16:25"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2022/JawaharPanchal.pdf"
file_local: "./_cache/files/2022/2022__jay_panchal.pdf"
slug: 2022__jay_panchal
status: archived
tags: [osqf, 2022, jay_panchal, variational_quantum_eigensolver_vqe]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# qicR: Quantum Information & Computation in R - Bringing quantum computing to the R ecosystem

_2022 · Jay Panchal_

**Headline:** Introducing qicR: An R package for quantum computing, with applications in finance and optimization

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2022/JawaharPanchal.pdf>
- Local: `./_cache/files/2022/2022__jay_panchal.pdf`
- Talk type: Talk
- Time slot: 16:05 - 16:25

## Topics
- quantum computing
- R/qicR integration
- portfolio optimization
- quantum algorithms
- quantum annealing
- financial applications

## Methods
- Variational Quantum Eigensolver (VQE)
- Quantum Approximate Optimization Algorithm (QAOA)
- QuTip simulations
- Qiskit circuits
- IQS qubit registers
- Qrack GPU execution

## Datasets used
*(none extracted)*

## Code & tools
- `qicR`
- `QuTip`
- `Qiskit`
- `Cirq`
- `IQS`
- `Qrack`
- `Rcpp`
- `Reticulate`

## Key findings
- qicR enables R users to run quantum algorithms like VQE via Python/R integration  
  > Integration\n\tQuTip: Target to apply measurement/density operators to prepare for VQE\n\tQiskit: Target to run VQE algorithm and corresponding circuit on arbitrary architecture
- Portfolio optimization using VQE shows promise but faces NISQ hardware limitations  
  > QC application in prototype/demo stage, limitation on hardware even with VQE algorithm
- D-Wave's annealing approach outperforms gate-based systems for finance optimization  
  > Nota Bene: The adiabatic/annealing solution from D-Wave here has significantly higher success due to higher flux qubit counts for optimization-specific problems
- Quantum volume estimates suggest 1000 logical qubits needed for practical advantage  
  > Estimated quantum volume VQ ≳ 1000 (logical qubits) → ∼ 1000X (physical qubits) factor for QEC

## Applications
- portfolio optimization
- option pricing simulation
- quantum machine learning
- risk management (VaR/CVaR)

## References cited
- Barkoutsos, Panagiotis Kl et al. "Improving variational quantum optimization using CVaR." Quantum 4 (2020): 256.
- Grant, Erica et al. "Benchmarking quantum annealing controls with portfolio optimization." Physical Review Applied 15.1 (2021): 014012.
- Nielsen, Michael A. and Isaac Chuang. "Quantum computation and quantum information." (2002)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Improving Variational Quantum Optimization using CVaR. Panagiotis Kl. Barkoutsos, Giacomo Nannicini, Anton Robert et al. (2020), *Quantum*. <https://doi.org/10.22331/q-2020-04-20-256> (free copy: <https://quantum-journal.org/papers/q-2020-04-20-256/pdf/>)
- Benchmarking Quantum Annealing Controls with Portfolio Optimization. Erica Grant, Travis S. Humble, Benjamin Stump (2021), *Physical Review Applied*. <https://doi.org/10.1103/physrevapplied.15.014012> (free copy: <https://link.aps.org/pdf/10.1103/PhysRevApplied.15.014012>)
- Portfolio Optimization of 40 Stocks Using the DWave Quantum Annealer. Jeffrey Cohen, Alex Khan, Clark Alexander (2020), *arXiv*. <https://arxiv.org/abs/2007.01430> (free copy: <https://arxiv.org/abs/2007.01430>)
- Quantum Computation and Quantum Information. Michael A. Nielsen, Isaac L. Chuang (2012). <https://doi.org/10.1017/cbo9780511976667>

## See also
- [`years/2022.md`](../wiki/years/2022.md)
- [`speakers/jay_panchal.md`](../wiki/speakers/jay_panchal.md)
- [`methods/variational_quantum_eigensolver_vqe.md`](../wiki/methods/variational_quantum_eigensolver_vqe.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202022__jay_panchal&talk=2022__jay_panchal).

