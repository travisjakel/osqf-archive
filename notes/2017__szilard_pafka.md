---
type: Talk
title: No-Bullshit Data Science
description: "Practical data science tips for big data analysis, emphasizing tools like data.table/xgboost and avoiding unnecessary complexity."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Szilard Pafka
speaker_slug: szilard_pafka
talk_type: Keynote
time_slot: "11:30 - 12:10"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/SzilardPafka.pdf"
file_local: "./_cache/files/2017/2017__szilard_pafka.pdf"
slug: 2017__szilard_pafka
status: archived
tags: [osqf, 2017, szilard_pafka, big_data_analysis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# No-Bullshit Data Science

_2017 · Szilard Pafka (Epoch)_

**Headline:** Practical data science tips for big data analysis, emphasizing tools like data.table/xgboost and avoiding unnecessary complexity.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/SzilardPafka.pdf>
- Local: `./_cache/files/2017/2017__szilard_pafka.pdf`
- Talk type: Keynote
- Time slot: 11:30 - 12:10

## Topics
- big data analysis
- machine learning
- data science practices
- tooling efficiency

## Methods
- Gradient Boosting Machines
- random forest
- linear models
- data aggregation
- hyperparameter search

## Datasets used
*(none extracted)*

## Code & tools
- `data.table`
- `xgboost`
- R packages
- Python scikit-learn
- Vowpal Wabbit
- `H2O`
- Spark MLlib

## Key findings
- High-performance packages (e.g., data.table, xgboost) are critical for big data analysis.  
  > Use R/Python and high performance packages (e.g. data.table, xgboost)
- Random forest on 1% of data can outperform linear models on full datasets.  
  > random forest on 1% of data beats linear on all data
- Distributed computing should only be used for embarrassingly parallel tasks.  
  > Only distribute embarrassingly parallel tasks (e.g. hyperparameter search for machine learning)

## Applications
- big data analysis
- machine learning model training

## References cited
- http://www.cs.cornell.edu/~alexn/papers/empirical.icml06.pdf
- http://lowrank.net/nikos/pubs/empirical.pdf
- http://blog.kaggle.com/2015/06/22/profiling-top-kagglers-owen-zhang-currently-1-in-the-world/

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/szilard_pafka.md`](../wiki/speakers/szilard_pafka.md)
- [`topics/big_data_analysis.md`](../wiki/topics/big_data_analysis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__szilard_pafka&talk=2017__szilard_pafka).

