---
type: Talk
title: "No Mystery: Synthetic Limit Order Books and Accelerated Training for Market Direction Prediction"
description: The talk presents methods using synthetic limit order books and accelerated training techniques to improve market direction prediction accuracy.
timestamp: "2026-12-28T00:00:00Z"
year: 2023
date: ~
speaker: Mark Bennett
speaker_slug: mark_bennett
talk_type: Talk
time_slot: "14:25 - 14:45"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/MarkBennett.pdf"
file_local: "./_cache/files/2023/2023__mark_bennett.pdf"
slug: 2023__mark_bennett
status: archived
tags: [osqf, 2023, mark_bennett]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# No Mystery: Synthetic Limit Order Books and Accelerated Training for Market Direction Prediction

_2023 · Mark Bennett (NVIDIA)_

**Headline:** The talk presents methods using synthetic limit order books and accelerated training techniques to improve market direction prediction accuracy.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/MarkBennett.pdf>
- Local: `./_cache/files/2023/2023__mark_bennett.pdf`
- Talk type: Talk
- Time slot: 14:25 - 14:45

## Topics
- limit order books (LOB)
- market direction prediction
- synthetic data generation
- accelerated machine learning training

## Methods
- synthetic limit order book generation
- deep convolutional neural networks (DeepLOB)
- GPU-accelerated training with RAPIDS and cuML
- hardware acceleration using NVIDIA GPUs

## Datasets used
- GOOG Limit Order Book
- AAPL 1-Second Fundamental from Intrinio

## Code & tools
- `RAPIDS`
- `cuML`
- DeepLOB (GitHub repository)
- NVIDIA GPU architecture
- `Python`
- C++

## Key findings
- The more detailed the limit order book, the higher the prediction accuracy for market direction.  
  > The More Detailed the Book the Higher the Prediction Accuracy (Percent Out of 100)
- GPU acceleration reduces training runtime by ~90% compared to CPU-based scikit-learn.  
  > Training runtime in seconds | scikit-learn | cuML 0 | 390 | 35
- Nonstationary market conditions make traditional signal separation strategies ineffective.  
  > Nonstationary Breaks These Strategies

## Applications
- market direction prediction
- intraday trading

## References cited
- LOBSTER: Limit Order Book Reconstruction System (Ruihong Huang, Tomas Polak)
- ABIDES: High-Fidelity Multi-Agent Market Simulation (David Byrd et al.)
- DeepLOB: Deep convolutional neural networks for limit order books (Zihao Zhang et al.)
- Financial Analytics with R (Mark J. Bennett, Dirk L. Hugen)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- DeepLOB: Deep Convolutional Neural Networks for Limit Order Books. Zihao Zhang, Stefan Zohren, Stephen Roberts (2019), *IEEE Transactions on Signal Processing*. <https://doi.org/10.1109/tsp.2019.2907260> (free copy: <https://ora.ox.ac.uk/objects/uuid:4411af59-2657-4e3e-8ee2-81032c37671c/files/s8k71nh102>)
- Financial Analytics with R. Mark J. Bennett, Dirk L. Hugen (2016). <https://doi.org/10.1017/cbo9781316584460>
- LOBSTER: Limit Order Book Reconstruction System. Ruihong Huang, Tomas Polak (2011). <https://doi.org/10.2139/ssrn.1977207>
- Accelerating Machine Learning Training Time for Limit Order Book Prediction. Mark Joseph Bennett (2022), *arXiv*. <https://arxiv.org/abs/2206.09041> (free copy: <https://arxiv.org/abs/2206.09041>)
- Benchmark Dataset for Mid-Price Forecasting of Limit Order Book Data with Machine Learning Methods. Adamantios Ntakaris, Martin Magris, Juho Kanniainen et al. (2017), *arXiv*. <https://doi.org/10.1002/for.2543> (free copy: <https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/for.2543>)
- Deep Learning modeling of Limit Order Book: a comparative perspective. Antonio Briola, Jeremy Turiel, Tomaso Aste (2020), *arXiv*. <https://arxiv.org/abs/2007.07319> (free copy: <https://arxiv.org/abs/2007.07319>)
- How informative is the Order Book Beyond the Best Levels? Machine Learning Perspective. Dat Thanh Tran, Juho Kanniainen, Alexandros Iosifidis (2022), *arXiv*. <https://arxiv.org/abs/2203.07922> (free copy: <https://arxiv.org/abs/2203.07922>)
- Investigating Limit Order Book Characteristics for Short Term Price Prediction: a Machine Learning Approach. Faisal I Qureshi (2018), *arXiv*. <https://arxiv.org/abs/1901.10534> (free copy: <https://arxiv.org/abs/1901.10534>)
- The Pricing of Options and Corporate Liabilities. Fischer Black, Myron Scholes (1973), *Journal of Political Economy*. <https://doi.org/10.1086/260062>
- Options, Futures, and Other Derivative Securities. Gerald D. Gay, John Hull (1990), *The Journal of Finance*. <https://doi.org/10.2307/2328826>
- The Elements of Statistical Learning. Trevor Hastie, Robert Tibshirani, Jerome Friedman (2009), *Springer Series in Statistics*. <https://doi.org/10.1007/978-0-387-84858-7>
- Multi-Horizon Forecasting for Limit Order Books: Novel Deep Learning Approaches and Hardware Acceleration using Intelligent Processing Units. Zihao Zhang, Stefan Zohren (2021), *arXiv*. <https://arxiv.org/abs/2105.10430> (free copy: <https://arxiv.org/abs/2105.10430>)
- Deep Learning for Portfolio Optimization. Zihao Zhang, Stefan Zohren, Stephen Roberts (2020), *The Journal of Financial Data Science*. <https://doi.org/10.3905/jfds.2020.1.042> (free copy: <https://arxiv.org/pdf/2005.13665>)

## See also
- [`years/2023.md`](../wiki/years/2023.md)
- [`speakers/mark_bennett.md`](../wiki/speakers/mark_bennett.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202023__mark_bennett&talk=2023__mark_bennett).

