# osqf-archive

**The talks of fifteen osQF / R-in-finance conferences (2009–2025), turned into
a searchable, chattable archive** — derived notes, embeddings, an entity graph,
and an MCP server — built end-to-end with local open-weight models on a single
workstation GPU (one RTX 3090 Ti, zero cloud calls in the pipeline).

Companion artifact to the paper *"Text, OCR, or Pixels? A Retrieval Decision
Matrix for Quant-Finance Documents, Built on Eighteen Years of the osQF
Archive"* (osQF 2026 submission — `docs/`).

Built and maintained by **Travis S. Jakel**. An independent, unofficial
project: not affiliated with or endorsed by the osQF conference.

## Chat with the archive in five minutes

No models, no GPU, no server needed. You need Python 3.10 or newer.

1. Install the archive's server (git is not needed):

   ```bash
   pip install "https://github.com/travisjakel/osqf-archive/archive/refs/heads/main.zip#subdirectory=osqf_mcp"
   ```

2. Download
   [`notes.duckdb`](https://github.com/travisjakel/osqf-archive/releases/latest/download/notes.duckdb)
   (about 35 MB) from this repo's **Releases**.
3. Check that it answers. In the folder that holds the file:

   ```bash
   python -c "from osqf_mcp.server import search_talks; print(search_talks('regime switching', k=2))"
   ```

4. Register the server in your MCP client (Claude Desktop, Claude Code,
   Cursor, ...). [`osqf_mcp/CLIENT_SETUP.md`](osqf_mcp/CLIENT_SETUP.md) has
   the configs to copy.

Then ask things like *"Who are the recurring experts on portfolio optimization
and what did they present most recently?"* or *"Which talks covered regime
switching, across all fifteen conferences?"*

Or use the **hosted endpoint** at `https://osqf.assetflow.ai` — same tools,
zero install, semantic search included (the server embeds queries for you).
It needs the shared bearer token from the conference talk's closing slide.

## What's inside

| path | contents |
|---|---|
| `notes/` | 626 derived talk notes (markdown; headline, key findings with verbatim evidence quotes, methods, source URL) |
| `wiki/` | rollup pages: years, speakers, 219 topics, 126 methods |
| `corrections/` | what people have put right: titles, speakers, papers, slides. The build applies it last |
| `R/pipeline/` | the 8-stage build pipeline (scrape → text extract → OCR gate → LLM extraction → render → embed → paper harvest → MCP precompute) |
| `osqfarchive/` | an R package: search and query the archive from R, offline, with no model |
| `R/query.R`, `R/assoc.R` | search by meaning from R, plus Personalized-PageRank associative retrieval (setup below) |
| `python/pixel/` | PixelRAG layer: page rendering, pixel embedding (late-interaction), VLM reader with crop-on-demand zoom, OCR serving |
| `osqf_mcp/` | the MCP server (stdio + authenticated HTTP), see its `CLIENT_SETUP.md` |
| `docs/` | the retrieval **decision matrix** and the paper |

Release assets (not tracked): `notes.duckdb` — chunks + embeddings, notes,
manifest, tags, precomputed related-talks/experts tables, and a persisted
full-text index so search works with zero models.

## Search it from R

```r
# install.packages("pak")
pak::pak("travisjakel/osqf-archive/osqfarchive")

library(osqfarchive)
osqf_download()       # once, about 35 MB
osqf_search("regime switching", k = 5)
```

[`osqfarchive/README.md`](osqfarchive/README.md) shows the rest. It matches
words and needs nothing else.

To search by meaning, use `R/query.R`. That needs a local embedding server:
[Ollama](https://ollama.com) with `ollama pull nomic-embed-text`, or see the
settings under "Rebuild it yourself".

1. Clone or download this repo.
2. Make a folder `embeddings/` in it and put two files from the **Releases**
   there: `notes.duckdb` and `talk_tags.fst`.
3. From the repo's root:

   ```r
   source("R/query.R")
   osqf_query("regime switching", k = 5)
   ```

## How it was built

1. **Scrape** the public conference agenda pages → manifest of 800+ entries.
2. **Extract text** per deck (pdftools/officer), with a **VLM-OCR pass**
   (PaddleOCR-VL served by vLLM) applied only where it beats native
   extraction — an acceptance gate keeps the better of the two per document.
3. **LLM extraction** (qwen3:14b via Ollama, forced tool-call): structured
   notes where every key finding must carry a **verbatim evidence quote**
   validated against the source text (69% corpus pass rate).
4. **Embeddings** (nomic-embed-text, 768-d) into DuckDB with an HNSW index;
   4,577 chunks: 4,007 from the notes of 507 talks, and one for each of the
   570 papers their slides cite (title, authors and journal only; the release
   database carries no paper text).
5. **Pixel layer**: 12,276 page images at 300 dpi, late-interaction
   (ColQwen-style MaxSim) retrieval — for the chart/table questions where all
   text pipelines fail.
6. **Entity graph**: talk↔topic/speaker/tag edges, IDF-weighted; Personalized
   PageRank surfaces bridging talks and per-topic experts.

When to use which layer is the point of the paper — the short version is in
[`docs/decision_matrix.md`](docs/decision_matrix.md).

## Rebuild it yourself

The pipeline is re-runnable from a clean clone (R ≥ 4.3 + a local model
server serving `qwen3:14b` and `nomic-embed-text`), run from the repo root:

```r
# smoke: one conference year end-to-end (MAX_NOTES caps the LLM stage)
Sys.setenv(OSQF_YEARS = "2025", MAX_NOTES = "2")
source("R/pipeline/run_all.R")
```

Ollama on `localhost:11434` is the default (`OLLAMA_URL` moves it). For an
OpenAI-compatible server instead (llama-swap, llama-server, vLLM, LM Studio),
set `LLM_LOCAL_BACKEND=llamaswap` and `LLAMASWAP_URL` to its
`/v1/chat/completions` URL; embeddings then go to the same server's
`/v1/embeddings` (or set `LLM_EMBED_URL` directly). The two clients are
`R/pipeline/llm_ollama.R` and `R/embed_local.R`.

A rebuild renders that year's pages in `notes/` from **your** extractions, so
with `MAX_NOTES` set, the talks you did not extract come back as short stubs
in place of the shipped notes; `git checkout -- notes` restores them. Rollup
pages land in `years/` and `speakers/` at the repo root (the shipped copies
live under `wiki/`).

The pixel/OCR layers additionally need a CUDA GPU and the Python services
under `python/pixel/` (each script documents its venv and serving mode).
Model weights are **not** in this repo — scripts pull from their upstream
repos (see `NOTICE.md` for licenses).

## Help put it right

A language model wrote the notes, so some of them are wrong. Every page in
`notes/` ends with a link to a short form, and every correction is a line in
one of two small tables in [`corrections/`](corrections/README.md).
[`CONTRIBUTING.md`](CONTRIBUTING.md) says how. If you gave one of the talks,
the slides we lack and the paper it became help most.

## How to cite

Use GitHub's **"Cite this repository"** button, which reads
[`CITATION.cff`](CITATION.cff). When you rely on what a talk says, cite the
talk and its speaker as well: every note carries the talk's own URL.

## Provenance, licensing, takedown

Talk decks are indexed from their **publicly posted** conference URLs; original
PDFs are **not redistributed** — every note links back to the source file.

- **Code**: Apache License 2.0 ([`LICENSE`](LICENSE)) from v0.2. v0.1 was
  released under MIT.
- **Derived notes and index**: CC BY 4.0 ([`LICENSE-DATA`](LICENSE-DATA)),
  covering the maintainer's own contribution only. Speakers' quotes and slides
  stay with their authors.
- **Redistributing or reusing either** means carrying the attribution in
  [`NOTICE.md`](NOTICE.md), which also has the exact credit line and the
  takedown process.
