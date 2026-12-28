---
type: Talk
title: Project and conquer
description: Efficient algorithms for large-scale data analysis using Krylov subspaces and projection methods.
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Bryan Lewis
speaker_slug: bryan_lewis
talk_type: Talk
time_slot: "16:30 - 16:50"
file_format: html
file_url: "https://web.archive.org/web/20170606000918/http://past.rinfinance.com/agenda/2017/talk/BryanLewis.html"
file_local: "./_cache/files/2017/2017__bryan_lewis.html"
slug: 2017__bryan_lewis
status: archived
tags: [osqf, 2017, bryan_lewis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Project and conquer

_2017 · Bryan Lewis (rstor.io / illposed.net)_

**Headline:** Efficient algorithms for large-scale data analysis using Krylov subspaces and projection methods.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20170606000918/http://past.rinfinance.com/agenda/2017/talk/BryanLewis.html>
- Local: `./_cache/files/2017/2017__bryan_lewis.html`
- Talk type: Talk
- Time slot: 16:30 - 16:50

## Topics
- Krylov subspaces
- matrix computations
- large-scale data analysis
- network centrality
- matrix completion

## Methods
- tcor algorithm
- SVD
- biclustering
- Krylov subspace methods
- SVT (singular value thresholding)

## Datasets used
*(none extracted)*

## Code & tools
- R (irlba package)
- R (s4vd package)
- GitHub (bwlewis/rfinance-2017)
- GitHub (bwlewis/tcor)

## Key findings
- tcor algorithm reduces computational cost for correlation thresholding by ~200x compared to brute force.  
  > brute force needs > 200 GFlops tcor solves exactly the same problem using about 1 GFlop
- Reformulated biclustering routines reduced runtime from 3,522s to 20s on a 1000×10,000 matrix.  
  > - Original routines 3,522s - Reformulated routines 20s
- Krylov subspace methods enable fast network centrality calculations (e.g., hub-authority scores).  
  > system.time(top <- topm(X, type="centrality")) # user 0.555 system elapsed 0.565
- SVT algorithm provides efficient matrix completion for missing data problems.  
  > Cool algorithm by Cai, Candès, Shen, prototype: https://github.com/bwlewis/rfinance-2017/svt.r
- Generalized Krylov subspaces solve regularized optimization problems with Lasso and subset selection variants.  
  > min 1/p||Xβ - y||^p_p + μ/q||Φ(β)||^q_q q = 1 (Lasso) and 0 < q < 1

## Applications
- network centrality analysis
- feature selection
- matrix completion
- data exploration
- large-scale SVD

## References cited
- arxiv.org/abs/1512.07246
- CRAN.R-project.org/package=irlba
- CRAN.R-project.org/package=s4vd

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Efficient Thresholded Correlation using Truncated Singular Value Decomposition. James Baglama, Michael Kane, Bryan Lewis et al. (2015), *arXiv*. <https://arxiv.org/abs/1512.07246> (free copy: <https://arxiv.org/abs/1512.07246>)

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/bryan_lewis.md`](../wiki/speakers/bryan_lewis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=60% (3/5)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__bryan_lewis&talk=2017__bryan_lewis).

