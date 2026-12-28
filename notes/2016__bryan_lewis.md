---
type: Talk
title: R in Practice
description: Using R for research with TAQ level II data in cloud environments
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Bryan Lewis
speaker_slug: bryan_lewis
talk_type: Talk
time_slot: "15:05 - 15:25"
file_format: html
file_url: "https://web.archive.org/web/20170928220300/http://past.rinfinance.com/agenda/2016/talk/BryanLewis.html"
file_local: "./_cache/files/2016/2016__bryan_lewis.html"
slug: 2016__bryan_lewis
status: archived
tags: [osqf, 2016, bryan_lewis, data_management]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# R in Practice

_2016 · Bryan Lewis_

**Headline:** Using R for research with TAQ level II data in cloud environments

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20170928220300/http://past.rinfinance.com/agenda/2016/talk/BryanLewis.html>
- Local: `./_cache/files/2016/2016__bryan_lewis.html`
- Talk type: Talk
- Time slot: 15:05 - 15:25

## Topics
- data management
- R programming
- cloud computing
- transaction cost analysis

## Methods
- Feather serialization
- doRedis parallel computing
- SciDB streaming API
- EC2 instance configuration

## Datasets used
- TAQ level II data

## Code & tools
- R
- `doRedis`
- `feathercache`
- `lz4`
- `Python`
- `SciDB`
- `Redis`

## Key findings
- Feather enables interoperability between R and Python for data frames  
  > Feather: a common data frame serialization format for R and Python
- Cloud storage optimization is critical for large datasets  
  > Cache/fast storage reuse is usually more important
- doRedis facilitates elastic computing on EC2  
  > Elastic computing with R and Redis on Amazon EC2

## Applications
- transaction cost analysis
- exploratory research programs

## References cited
- http://blog.cloudera.com/blog/2016/03/feather-a-fast-on-disk-format-for-data-frames-for-r-and-python-powered-by-apache-arrow/
- http://www.eecs.berkeley.edu/~ganesha/disk-irrelevant_hotos2011.pdf

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/bryan_lewis.md`](../wiki/speakers/bryan_lewis.md)
- [`topics/data_management.md`](../wiki/topics/data_management.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__bryan_lewis&talk=2016__bryan_lewis).

