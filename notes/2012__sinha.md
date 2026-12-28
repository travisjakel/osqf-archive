---
type: Talk
title: All Words Are Not Made Equal
description: Presentation of a method to quantify financial text by distinguishing facts from opinions using classifiers and domain-specific dictionaries.
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Sinha
speaker_slug: sinha
talk_type: Talk
time_slot: "14:10 - 14:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Bhattacharyya%2BPendergrass%2BSinha.pdf"
file_local: "./_cache/files/2012/2012__sinha.pdf"
slug: 2012__sinha
status: archived
tags: [osqf, 2012, sinha]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# All Words Are Not Made Equal

_2012 · Sinha_

**Headline:** Presentation of a method to quantify financial text by distinguishing facts from opinions using classifiers and domain-specific dictionaries.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Bhattacharyya%2BPendergrass%2BSinha.pdf>
- Local: `./_cache/files/2012/2012__sinha.pdf`
- Talk type: Talk
- Time slot: 14:10 - 14:30

## Topics
- textual analysis
- sentiment analysis
- financial text processing
- machine learning in finance

## Methods
- Naïve Bayes classifier
- N-grams
- Harvard IV dictionary
- Notre Dame dictionary

## Datasets used
- "Abreast of the Market" column from WSJ (1984-2000)
- 10-K filings word lists

## Code & tools
- `Python`
- `NLTK`
- R-package (planned)

## Key findings
- Human agreement on article 'opinion' was 73.3% for optimism, 79.3% for pessimism  
  > Agreement       73.3%      79.3%       57.3%      63.3%
- Notre Dame dictionary outperformed Harvard IV for negative facts classification  
  > Accuracy           53.29%       35.53%           75.13%
- N-grams improved classification accuracy over simple word counts  
  > Ngrams perform better than word or word N-grams
- Naïve Bayes with 3000-word features achieved 82% accuracy for positive facts  
  > Accuracy           56.58%       59.21%           82.00%
- Financial news and 10-Ks use distinct vocabularies (e.g., 'rally' vs. 'deferred')  
  > 3466 top words in 10 K do not occur in the "Abreast of the Market"

## Applications
- financial sentiment analysis
- market reaction studies
- textual information quantification

## References cited
- Tetlock (2007)
- Loughran and McDonald (2010)
- Sinha(2011) Underreaction to News in the US Stock Market

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Underreaction to News in the US Stock Market. Nitish Ranjan Sinha (2010). <https://doi.org/10.2139/ssrn.1572614>

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/sinha.md`](../wiki/speakers/sinha.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=40% (2/5)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__sinha&talk=2012__sinha).

