---
type: Talk
title: An Introduction to Distributed Computing in R
description: "The talk introduces distributed computing in R using ZMQ messaging patterns, doRedis for elastic computing, and SciDB for array database operations."
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Armstrong/Lewis
speaker_slug: armstrong_and_lewis
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/workshop/Armstrong%2BLewis.pdf"
file_local: "./_cache/files/2013/2013__armstrong_and_lewis.pdf"
slug: 2013__armstrong_and_lewis
status: archived
tags: [osqf, 2013, armstrong_and_lewis, distributed_computing]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# An Introduction to Distributed Computing in R

_2013 · Armstrong/Lewis (KLS Diversified Asset Management, Paradigm4)_

**Headline:** The talk introduces distributed computing in R using ZMQ messaging patterns, doRedis for elastic computing, and SciDB for array database operations.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/workshop/Armstrong%2BLewis.pdf>
- Local: `./_cache/files/2013/2013__armstrong_and_lewis.pdf`
- Talk type: Tutorial

## Topics
- Distributed Computing
- Messaging Patterns
- Elastic Computing
- Array Databases

## Methods
- ZeroMQ (ZMQ) messaging patterns
- doRedis for elastic computing
- SciDB array operations

## Datasets used
*(none extracted)*

## Code & tools
- `rzmq`
- `doRedis`
- `doDeathstar`
- `SciDB`
- `quantmod`
- `xts`
- `foreach`
- `plyr`

## Key findings
- ZMQ's Request-Reply pattern enables synchronous client-server communication with RPC capabilities.  
  > send.socket(responder, req * req)

## Applications
- Remote Procedure Calls (RPC)
- Elastic Computing
- Array Database Operations

## References cited
- The Guide (ZMQ documentation)

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/armstrong_and_lewis.md`](../wiki/speakers/armstrong_and_lewis.md)
- [`topics/distributed_computing.md`](../wiki/topics/distributed_computing.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (1/1)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__armstrong_and_lewis&talk=2013__armstrong_and_lewis).

