---
type: Talk
title: Capital Markets Use Cases for Retrieval Augmented Generation Chatbots
description: "NVIDIA presents RAG chatbots for capital markets, focusing on middle/back-office use cases with private document corpora."
timestamp: "2026-12-28T00:00:00Z"
year: 2024
date: ~
speaker: Mark Bennet
speaker_slug: mark_bennet
talk_type: Talk
time_slot: "09:05 - 09:25"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2024/MarkBennet.pdf"
file_local: "./_cache/files/2024/2024__mark_bennet.pdf"
slug: 2024__mark_bennet
status: archived
tags: [osqf, 2024, mark_bennet]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Capital Markets Use Cases for Retrieval Augmented Generation Chatbots

_2024 · Mark Bennet (NVIDIA Financial Services)_

**Headline:** NVIDIA presents RAG chatbots for capital markets, focusing on middle/back-office use cases with private document corpora.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2024/MarkBennet.pdf>
- Local: `./_cache/files/2024/2024__mark_bennet.pdf`
- Talk type: Talk
- Time slot: 09:05 - 09:25

## Topics
- Retrieval Augmented Generation (RAG) chatbots
- capital markets document processing
- financial NLP
- derivative transaction analysis
- model calibration in dynamic markets

## Methods
- RAG (Retrieval-Augmented Generation)
- Mixtral 8x7B LLM
- FAISS vector library
- Sharpe Ratio optimization

## Datasets used
- SEC's Edgar
- Reuters
- SeekingAlpha
- FinGPT data sources (Yahoo, GuruFocus, FMP, etc.)

## Code & tools
- Mixtral 8x7B
- `FAISS`
- NeMo RAG Chatbot
- `Python`
- NVIDIA NGC API
- GitHub repositories (FinGPT, FinML, NVIDIA/GenerativeAIExamples)

## Key findings
- Dynamic market conditions require continuous model recalibration for accurate sentiment analysis.  
  > Imperative to Continually Update Models to Ensure Calibration to Prevailing Market Conditions
- RAG chatbots can process private financial documents for settlement instructions and derivative analysis.  
  > Chatbot Locates Transaction and Summarizes... settlement instructions for the Additional Call Option
- Sharpe Ratio is critical for evaluating financial ML strategies in volatile markets.  
  > Sharpe Ratio Adjusts the Mean Return to Account for the Volatility of Returns

## Applications
- confirmations processing
- settlement instructions retrieval
- derivative profit/loss analysis
- risk management

## References cited
- FinGPT (github.com/AI4Finance-Foundation/FinGPT)
- FinML (github.com/AI4Finance-Foundation/FinML)

## See also
- [`years/2024.md`](../wiki/years/2024.md)
- [`speakers/mark_bennet.md`](../wiki/speakers/mark_bennet.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202024__mark_bennet&talk=2024__mark_bennet).

