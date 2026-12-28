---
type: Talk
title: GPU computing with the gputools package
description: The gputools R package enables GPU computing for statistical analysis and machine learning.
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Buckner/Seligman
speaker_slug: buckner_and_seligman
talk_type: Talk
time_slot: "09:00 - 09:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Buckner%2BSeligman.pdf"
file_local: "./_cache/files/2010/2010__buckner_and_seligman.pdf"
slug: 2010__buckner_and_seligman
status: archived
tags: [osqf, 2010, buckner_and_seligman, cuda]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# GPU computing with the gputools package

_2010 · Buckner/Seligman_

**Headline:** The gputools R package enables GPU computing for statistical analysis and machine learning.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Buckner%2BSeligman.pdf>
- Local: `./_cache/files/2010/2010__buckner_and_seligman.pdf`
- Talk type: Talk
- Time slot: 09:00 - 09:30

## Topics
- GPU computing
- R programming
- parallel processing
- bioinformatics

## Methods
- CUDA
- matrix multiplication
- QR decomposition
- Granger causality testing

## Datasets used
*(none extracted)*

## Code & tools
- `gputools`
- `CUDA`
- R
- `cudaBLAS`
- `Bioconductor`

## Key findings
- The gputools package was first released in spring 2009 for GPU-accelerated statistical computing.  
  > Buckner et al. release “gputools” 0.1 in spring, 2009.
- The package includes GPU implementations of linear models, clustering, and correlation analysis.  
  > Contributions from MBNI team include: Correlation - Pearson and Kendall... SVM training... SVD...
- QR decomposition requires 1000×1000 matrices to achieve 10x speedups over CPUs.  
  > 1000 × 1000 matrix needed for breakeven, more like 4000 × 4000 needed to start seeing 10x.
- The package is available on CRAN for Linux and 32-bit Mac with CUDA support.  
  > gputools v0.2 supported on Linux, 32–bit Mac; available from CRAN.

## Applications
- gene-expression analysis
- statistical computing
- machine learning

## References cited
- Bioinformatics, 2010 26(1):134–135
- Li et al., 2002
- Goodnight et al., 2003
- Moravanszky, 2003

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/buckner_and_seligman.md`](../wiki/speakers/buckner_and_seligman.md)
- [`methods/cuda.md`](../wiki/methods/cuda.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__buckner_and_seligman&talk=2010__buckner_and_seligman).

