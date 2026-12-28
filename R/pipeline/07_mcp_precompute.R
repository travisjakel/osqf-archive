#' 07_mcp_precompute.R — build the self-contained MCP release database.
#'
#' Takes the live embeddings/notes.duckdb (chunks + paper_chunks) and produces
#' an ENRICHED copy in the release-assets dir with everything the osqf_mcp
#' server needs from a single file:
#'   talks          talk-level manifest (sanitized: no local file paths)
#'   notes          derived note markdown per talk (from the IP-gated staging
#'                  export, NOT the raw notes dir)
#'   talk_tags      topic/method tags per talk
#'   paper_links    talk -> companion-paper edges
#'   related_talks  precomputed Personalized-PageRank neighbours per talk
#'   experts        precomputed PPR speaker ranking per topic/method/tag entity
#'   about_info     build metadata
#'   + a DuckDB FTS index over chunks.text (zero-model BM25 fallback)
#'
#' The build machine must not appear in the file. Chunk text is copied with the
#' wiki root rewritten to "." (the notes' "- Local:" line carries an absolute
#' path), and section 10 scans every text column of the finished db for this
#' machine's user name, host name, home directory and wiki root. A hit deletes
#' the db and stops: the release db is a published artifact that the export
#' gate in 90_export_public.R never reads.
#'
#' PPR design mirrors assoc.R (entity-only graph, IDF edge weights, lift over
#' uniform-restart baseline, 2-hop neighbourhood restriction).
#'
#' Run AFTER 90_export_public.R (needs the gated staging notes/):
#'   Rscript scripts/90_export_public.R
#'   Rscript scripts/07_mcp_precompute.R
#'
#' Env overrides: OSQF_WIKI_ROOT, OSQF_STAGE_DIR, OSQF_ASSETS_DIR

suppressPackageStartupMessages({
  library(data.table); library(duckdb); library(DBI); library(fst); library(igraph)
})

# titles and speakers go into the release as corrections/talks.csv has them, like the pages;
# slugify_speaker() comes with the helpers
source("R/pipeline/00_helpers.R")
source("R/pipeline/corrections_lib.R")

HOME_DOCS <- path.expand("~")
ROOT   <- Sys.getenv("OSQF_WIKI_ROOT",  ".")
STAGE  <- Sys.getenv("OSQF_STAGE_DIR",  ".")
ASSETS <- Sys.getenv("OSQF_ASSETS_DIR", "release")

LIVE_DB <- file.path(ROOT, "embeddings", "notes.duckdb")
OUT_DB  <- file.path(ASSETS, "notes.duckdb")

stopifnot(file.exists(LIVE_DB), dir.exists(file.path(STAGE, "notes")))
dir.create(ASSETS, recursive = TRUE, showWarnings = FALSE)

# ---- 1. compact copy of the live db (chunks + paper_chunks travel with it) -----
# Rebuilt table by table, NOT file-copied: the live db's DELETE-then-INSERT
# re-embeds leave deleted rows inside partly-used row groups that DuckDB never
# reclaims, so a file copy shipped two copies of every chunk (8,242 physical rows
# for 4,111 live ones, 117 MB). Each table is created from its own DDL (keeps the
# PRIMARY KEY and FLOAT[768] types), filled with the live rows only, and its
# HNSW index rebuilt exactly as 05/06 build it. EXPORT/IMPORT DATABASE cannot do
# this: the FTS macros reference fts-internal functions and the import fails.
if (file.exists(OUT_DB)) unlink(OUT_DB)
wal <- paste0(OUT_DB, ".wal"); if (file.exists(wal)) unlink(wal)
con <- dbConnect(duckdb::duckdb(), OUT_DB)
# Disconnected explicitly at the end: a top-level on.exit() fires immediately
# under source() (see 05_build_embeddings.R).
dbExecute(con, "INSTALL vss; LOAD vss;")
dbExecute(con, "SET hnsw_enable_experimental_persistence = true;")
dbExecute(con, sprintf("ATTACH '%s' AS live (READ_ONLY)", normalizePath(LIVE_DB, winslash = "/")))
# The live notes' "- Local:" line holds the deck's absolute path on the build
# machine, and the Source chunk carries it. Rewrite the wiki root to "." on the
# way in (both slash styles), the same rewrite the export applies to notes/, so
# the text is clean BEFORE the HNSW and FTS indexes are built over it.
root_fwd <- normalizePath(ROOT, winslash = "/", mustWork = TRUE)
root_bck <- gsub("/", "\\", root_fwd, fixed = TRUE)
# paper_chunks exists only once 06_harvest_papers.R has run; run_all.R does not
# run it, so a fresh clone's db has chunks alone and that is a valid build.
live_tabs <- dbGetQuery(con, "SELECT table_name FROM duckdb_tables() WHERE database_name = 'live'")$table_name
stopifnot("chunks" %in% live_tabs)
if (!"paper_chunks" %in% live_tabs) cat("paper_chunks  not in the live db (06_harvest_papers.R not run); skipped\n")
# The release carries NO paper text: paper_chunks is created from its DDL and left empty, so
# a query against it returns no rows instead of an error. Licence check 2026-12-21
# (_cache/db_r7/arxiv_licences.R): of the 14 harvested arXiv papers, 12 carry arXiv's
# non-exclusive distribution licence (only arXiv may redistribute them), 1 CC BY-NC-SA and
# 1 CC BY. The papers stay reachable through paper_links and the notes' links. The local
# index keeps its copy (it is never published).
for (tb in intersect(c("chunks", "paper_chunks"), live_tabs)) {
  ddl <- dbGetQuery(con, sprintf(
    "SELECT sql FROM duckdb_tables() WHERE database_name = 'live' AND table_name = '%s'", tb))$sql
  stopifnot(length(ddl) == 1L)
  dbExecute(con, ddl)
  if (tb == "paper_chunks") { cat("paper_chunks  created empty: paper text is not released\n"); next }
  dbExecute(con, sprintf(
    "INSERT INTO main.%s SELECT * REPLACE (replace(replace(text, ?, '.'), ?, '.') AS text) FROM live.%s",
    tb, tb), params = list(root_fwd, root_bck))
  n_rw <- dbGetQuery(con, sprintf(
    "SELECT count(*) n FROM live.%s WHERE contains(text, ?) OR contains(text, ?)", tb),
    params = list(root_fwd, root_bck))$n
  cat(sprintf("%-13s %d rows had the wiki root rewritten to '.'\n", tb, n_rw))
  dbExecute(con, sprintf("CREATE INDEX %s_emb_idx ON %s USING HNSW (embedding) WITH (metric = 'cosine')", tb, tb))
  n_live <- dbGetQuery(con, sprintf("SELECT count(*) n FROM live.%s", tb))$n
  n_out  <- dbGetQuery(con, sprintf("SELECT count(*) n FROM main.%s", tb))$n
  stopifnot(identical(n_live, n_out))
  cat(sprintf("%-13s %d live rows copied, HNSW rebuilt\n", tb, n_out))
}
dbExecute(con, "DETACH live")

# ---- 2. talks (sanitized manifest) ---------------------------------------------
man <- apply_talk_corrections(as.data.table(read_fst(file.path(ROOT, "manifest.fst"))))
talks <- man[, .(slug, year, speaker = speaker_raw, speaker_slug, title,
                 talk_type, time_slot, file_url, file_ext, download_status)]
setorder(talks, year, slug)
dbWriteTable(con, "talks", talks, overwrite = TRUE)

# ---- 3. notes (gated markdown from the staging export) -------------------------
note_files <- list.files(file.path(STAGE, "notes"), pattern = "\\.md$", full.names = TRUE)
notes <- rbindlist(lapply(note_files, function(f) {
  data.table(slug = sub("\\.md$", "", basename(f)),
             markdown = paste(readLines(f, warn = FALSE, encoding = "UTF-8"),
                              collapse = "\n"))
}))
dbWriteTable(con, "notes", notes, overwrite = TRUE)

# ---- 4. talk_tags + paper_links -------------------------------------------------
tags <- as.data.table(read_fst(file.path(ROOT, "embeddings", "talk_tags.fst")))
dbWriteTable(con, "talk_tags", tags, overwrite = TRUE)
pl_path <- file.path(ROOT, "embeddings", "paper_links.fst")
if (file.exists(pl_path)) {
  dbWriteTable(con, "paper_links", as.data.table(read_fst(pl_path)), overwrite = TRUE)
}

# ---- 5. entity graph (same design as assoc.R: entity-only, IDF weights) --------
talk_slugs <- unique(notes$slug)
ent <- rbindlist(lapply(note_files, function(f) {
  slug <- sub("\\.md$", "", basename(f))
  tx <- paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  # (the export moves the rollups under wiki/, so the link may start with ../wiki/)
  m <- regmatches(tx, gregexpr("\\.\\./(wiki/)?(topics|speakers)/([a-z0-9_]+)\\.md\\)", tx))[[1]]
  if (!length(m)) return(NULL)
  e <- sub("\\.md$", "", sub("\\)$", "", sub("\\.\\./(wiki/)?", "", m)))
  # multibyte chars shift regmatches offsets on some notes -> drop any
  # extraction that isn't a clean entity path
  e <- e[grepl("^(topics|speakers)/[a-z0-9_]+$", e)]
  if (!length(e)) return(NULL)
  data.table(talk = slug, entity = unique(e))
}), use.names = TRUE)
ent <- rbind(ent, tags[slug %in% talk_slugs, .(talk = slug, entity = paste0("tag/", tag_value))])
ent <- unique(ent)
ent[, deg := .N, by = entity]
ent[, w := log(length(talk_slugs) / deg)]
edges <- ent[w > 0, .(from = paste0("talk:", talk), to = entity, weight = w)]

g <- graph_from_data_frame(edges[, .(from, to)], directed = FALSE)
E(g)$weight <- edges$weight
g <- simplify(g, edge.attr.comb = list(weight = "sum"))
node_names <- V(g)$name
is_talk_node <- startsWith(node_names, "talk:")
base <- page_rank(g, weights = E(g)$weight, damping = 0.5)$vector
cat(sprintf("graph: %d nodes (%d talks), %d edges\n",
            vcount(g), sum(is_talk_node), ecount(g)))

.ppr_from <- function(seed_node, hops = 2L) {
  pers <- rep(0, vcount(g)); names(pers) <- node_names
  pers[seed_node] <- 1
  pr <- page_rank(g, personalized = pers, weights = E(g)$weight, damping = 0.5)$vector
  lift <- pr / (base + 1e-12)
  nb <- names(ego(g, order = hops, nodes = seed_node)[[1]])
  dt <- data.table(name = node_names, lift = lift)[name %in% nb]
  dt[startsWith(name, "talk:")][name != seed_node][order(-lift)]
}

# ---- 6. related_talks: top-10 PPR neighbours per talk ---------------------------
talk_nodes <- node_names[is_talk_node]
related <- rbindlist(lapply(talk_nodes, function(tn) {
  r <- head(.ppr_from(tn), 10L)
  if (!nrow(r)) return(NULL)
  data.table(slug = sub("^talk:", "", tn), rank = seq_len(nrow(r)),
             related_slug = sub("^talk:", "", r$name), lift = round(r$lift, 2))
}))
if (!nrow(related)) related <- data.table(slug = character(), rank = integer(),
                                          related_slug = character(), lift = numeric())
dbWriteTable(con, "related_talks", related, overwrite = TRUE)
cat(sprintf("related_talks: %d rows for %d talks\n", nrow(related), uniqueN(related$slug)))

# ---- 7. experts: PPR speaker ranking per topic/method/tag entity ----------------
speaker_of <- talks[, .(slug, speaker, speaker_slug)]
ent_nodes <- setdiff(node_names[!is_talk_node],
                     grep("^speakers/", node_names, value = TRUE))
experts <- rbindlist(lapply(ent_nodes, function(en) {
  r <- .ppr_from(en)
  if (!nrow(r)) return(NULL)
  r[, slug := sub("^talk:", "", name)]
  sp <- merge(r, speaker_of, by = "slug")[!is.na(speaker_slug) & nzchar(speaker_slug)]
  if (!nrow(sp)) return(NULL)
  agg <- sp[, .(score = sum(lift), n_talks = .N,
                speaker = first(speaker)), by = speaker_slug][order(-score)]
  head(agg, 10L)[, .(entity = en, rank = .I, speaker, speaker_slug,
                     score = round(score, 2), n_talks)]
}))
# A partial rebuild (one conference year in the manifest) can leave no speaker
# to rank; write an empty table with the right columns rather than fail.
if (!nrow(experts)) experts <- data.table(entity = character(), rank = integer(), speaker = character(),
                                          speaker_slug = character(), score = numeric(), n_talks = integer())
dbWriteTable(con, "experts", experts, overwrite = TRUE)
cat(sprintf("experts: %d rows for %d entities\n", nrow(experts), uniqueN(experts$entity)))

# ---- 8. FTS index (zero-model BM25 fallback) ------------------------------------
dbExecute(con, "INSTALL fts; LOAD fts;")
dbExecute(con, "PRAGMA create_fts_index('chunks', 'chunk_id', 'text', 'section', overwrite=1)")
cat("FTS index built over chunks(text, section)\n")

# ---- 9. about_info ---------------------------------------------------------------
counts <- list(
  n_talks_manifest = nrow(talks), n_notes = nrow(notes),
  n_chunks   = dbGetQuery(con, "SELECT count(*) n FROM chunks")$n,
  n_paper_chunks = tryCatch(dbGetQuery(con, "SELECT count(*) n FROM paper_chunks")$n,
                            error = function(e) 0L),
  n_tags = nrow(tags), n_related = nrow(related), n_experts = nrow(experts))
about <- data.table(
  k = c("product", "version", "built", "coverage", names(counts), "provenance", "license",
        "author"),
  v = c("osqf-archive MCP database",
            "v0.4",
            format(Sys.Date()),
            sprintf("the talks of %d osQF / R-in-finance conferences (%d-%d)",
                    uniqueN(talks$year), min(talks$year), max(talks$year)),
            as.character(unlist(counts)),
            "Derived notes + embeddings from publicly posted conference decks; original PDFs are NOT redistributed - use file_url links. Companion papers are links only (paper_links); no paper text is included.",
            paste("Apache-2.0 (code; v0.1 was MIT); derived notes CC BY 4.0 for the",
                  "maintainer's contribution only - speakers' quotes and slides stay with",
                  "their authors. See NOTICE.md."),
            "Travis S. Jakel"))
setnames(about, c("k", "v"), c("key", "value"))
dbWriteTable(con, "about_info", about, overwrite = TRUE)

dbExecute(con, "CHECKPOINT")

# ---- 10. BUILD-MACHINE GATE ------------------------------------------------------
# Every text column of every table in the finished db is searched, lower-cased,
# for this machine's user name, host name, home directory and wiki root. Nothing
# is hard-coded: the needles come from the machine running the build, so the gate
# works for anyone who rebuilds. Names shorter than 4 characters are skipped
# (a user called "r" would match everything). A hit deletes the db.
si <- Sys.info()
home <- normalizePath(path.expand("~"), winslash = "/", mustWork = FALSE)
needles <- c(user = si[["user"]], host = si[["nodename"]],
             home = home, home_bck = gsub("/", "\\", home, fixed = TRUE),
             root = root_fwd, root_bck = root_bck)
needles <- tolower(needles[nchar(needles) >= 4L])
needles <- needles[!duplicated(needles)]
txt_cols <- dbGetQuery(con, "
  SELECT c.schema_name, c.table_name, c.column_name
  FROM duckdb_columns() c JOIN duckdb_tables() t
    ON t.database_name = c.database_name AND t.schema_name = c.schema_name
   AND t.table_name = c.table_name
  WHERE c.database_name = current_database() AND c.data_type = 'VARCHAR'
  ORDER BY 1, 2, 3")
stopifnot(nrow(txt_cols) > 0L)
leaks <- list()
for (i in seq_len(nrow(txt_cols))) {
  for (nd in names(needles)) {
    n <- dbGetQuery(con, sprintf(
      'SELECT count(*) n FROM "%s"."%s" WHERE contains(lower("%s"), ?)',
      txt_cols$schema_name[i], txt_cols$table_name[i], txt_cols$column_name[i]),
      params = list(needles[[nd]]))$n
    if (n > 0) leaks[[length(leaks) + 1L]] <- sprintf(
      "%s.%s.%s: %d rows contain this machine's %s",
      txt_cols$schema_name[i], txt_cols$table_name[i], txt_cols$column_name[i], n,
      sub("_bck$", " (backslash form)", nd))
  }
}
if (length(leaks)) {
  cat("\n!!! BUILD-MACHINE GATE FAILED -- the release db names the machine that built it:\n")
  cat(paste0("  ", unlist(leaks), collapse = "\n"), "\n")
  dbDisconnect(con, shutdown = TRUE)
  unlink(c(OUT_DB, paste0(OUT_DB, ".wal")))
  stop("release db deleted. Rewrite the source text in section 1 and re-run.")
}
cat(sprintf("BUILD-MACHINE GATE PASSED: %d text columns x %d needles, 0 hits.\n",
            nrow(txt_cols), length(needles)))

cat(sprintf("\nDONE: %s (%.1f MB)\n", OUT_DB, file.size(OUT_DB) / 2^20))
for (t in dbGetQuery(con, "SHOW TABLES")$name)
  cat(sprintf("  %-16s %8d rows\n", t,
              dbGetQuery(con, sprintf('SELECT count(*) n FROM "%s"', t))$n))

dbDisconnect(con, shutdown = TRUE)
