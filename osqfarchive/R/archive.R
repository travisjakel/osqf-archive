# The six ways into the archive. Names, arguments and columns are those of the functions in the
# Console of the archive's online workbench, so a line written there runs here.

#' Search the talks
#'
#' Ranks the archive's pieces of text by how well their words match the query (BM25). A piece is
#' one part of a talk's notes, such as its key findings, or one paper its slides cite; a talk can
#' therefore appear more than once. Words are matched by their stems, so "volatilities" also
#' finds "volatility". The meaning of a query is not considered, only its words.
#'
#' @param query Words to look for.
#' @param k How many hits.
#' @param year `NULL`, or one or more years.
#' @param speaker A speaker's name or part of it. `""` for all.
#' @param topic One of the archive's tags, such as `"portfolio optimization"`. `""` for all.
#' @return A data frame, best hit first: `slug` (the talk's id), `year`, `speaker`, `title`,
#'   `section`, `score`, `snippet` (the first 400 characters of the piece) and `file_url` (the
#'   slides).
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_search("robust covariance")
#' osqf_search("garch", k = 3, year = 2017:2019)
#' options(old)
osqf_search <- function(query, k = 10, year = NULL, speaker = "", topic = "") {
  query <- one_string(query, "query"); k <- whole(k, "k")
  con <- osqf_connection()
  where <- talk_filter(year, speaker, topic)
  terms <- stems(con, query)
  if (!length(terms)) {
    message("The query holds no words to look for.")
    terms <- ""
  }
  # The same sum as DuckDB's match_bm25(), over the index tables stored in the file. DuckDB's
  # function needs an extension that is downloaded at first use; this needs only the file.
  sql <- paste0("
    WITH q AS (SELECT termid, df FROM fts_main_chunks.dict WHERE term IN (", marks(terms), ")),
    f AS (SELECT t.docid, t.termid, count(*) AS tf
          FROM fts_main_chunks.terms t JOIN q ON t.termid = q.termid GROUP BY t.docid, t.termid),
    s AS (SELECT num_docs, avgdl FROM fts_main_chunks.stats),
    hits AS (SELECT d.name AS chunk_id,
                    sum(log((s.num_docs - q.df + 0.5) / (q.df + 0.5) + 1)
                        * (f.tf * 2.2) / (f.tf + 1.2 * (0.25 + 0.75 * d.len / s.avgdl))) AS score
             FROM f JOIN q ON f.termid = q.termid JOIN fts_main_chunks.docs d ON d.docid = f.docid, s
             GROUP BY d.name)
    SELECT c.slug, c.year, c.speaker, t.title, c.section, round(h.score, 3) AS score,
           substr(c.text, 1, 400) AS snippet, t.file_url
    FROM hits h JOIN chunks c ON c.chunk_id = h.chunk_id LEFT JOIN talks t ON t.slug = c.slug
    WHERE TRUE", where$sql, "
    ORDER BY h.score DESC, c.chunk_id LIMIT ?")
  as_table(DBI::dbGetQuery(con, sql, params = c(as.list(terms), where$params, list(k))), c("snippet", "file_url"))
}

#' Read one talk
#'
#' @param slug The talk's id, as the other functions give it, such as `"2019__kris_boudt"`.
#' @return A data frame with one row: `slug`, `year`, `speaker`, `title`, `talk_type`,
#'   `file_url`, `tags` (separated by commas) and `note`, the archive's notes on the talk as
#'   Markdown text. For a talk whose slides the archive does not have, the note says so.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' talk <- osqf_talk("2018__kris_boudt")
#' talk$title
#' cat(talk$note)
#' options(old)
osqf_talk <- function(slug) {
  slug <- one_string(slug, "slug"); con <- osqf_connection()
  d <- DBI::dbGetQuery(con, "
    SELECT t.slug, t.year, t.speaker, t.title, t.talk_type, t.file_url,
           (SELECT string_agg(tag_value, ', ' ORDER BY rowid) FROM talk_tags g WHERE g.slug = t.slug) AS tags,
           (SELECT markdown FROM notes n WHERE n.slug = t.slug) AS note
    FROM talks t WHERE t.slug = ?", params = list(slug))
  if (!nrow(d)) no_such_talk(con, slug)
  # the page's header repeats the columns; links into the project's own folders lead nowhere
  # from here, so only their text stays
  d$note <- sub("(?s)^---\n.*?\n---\n\\s*", "", d$note, perl = TRUE)
  d$note <- gsub("\\[([^]]*)\\]\\((?:\\.\\./|/)[^)]*\\)", "\\1", d$note, perl = TRUE)
  as_table(d, c("file_url", "note"))
}

#' Talks related to a talk
#'
#' Neighbours in a graph that joins talks through the speakers, topics and tags they share; rare
#' things in common count for more. They were worked out when the archive was built.
#'
#' @inheritParams osqf_talk
#' @param k How many, at most 10.
#' @return A data frame: `rank`, `slug`, `year`, `speaker`, `title`, `lift` (how much closer than
#'   chance) and `file_url`. No rows for a talk that shares nothing.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_related("2018__kris_boudt")
#' options(old)
osqf_related <- function(slug, k = 10) {
  slug <- one_string(slug, "slug"); k <- whole(k, "k"); con <- osqf_connection()
  if (!nrow(DBI::dbGetQuery(con, "SELECT 1 AS x FROM talks WHERE slug = ?", params = list(slug)))) no_such_talk(con, slug)
  as_table(DBI::dbGetQuery(con, "
    SELECT r.rank, r.related_slug AS slug, t.year, t.speaker, t.title, r.lift, t.file_url
    FROM related_talks r LEFT JOIN talks t ON t.slug = r.related_slug
    WHERE r.slug = ? ORDER BY r.rank LIMIT ?", params = list(slug, k)), "file_url")
}

#' Who has presented most on a topic
#'
#' @param topic A topic, method or tag, such as `"portfolio optimization"`.
#' @param k How many speakers, at most 10.
#' @return A data frame: `rank`, `speaker`, `speaker_slug`, `score` and `n_talks`. For a topic
#'   the archive does not know it has no rows, and a message names the closest ones.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_experts("portfolio optimization")
#' options(old)
osqf_experts <- function(topic, k = 10) {
  topic <- one_string(topic, "topic"); k <- whole(k, "k"); con <- osqf_connection()
  s <- slugify(topic)
  pick <- function(entity) DBI::dbGetQuery(con, "
    SELECT rank, speaker, speaker_slug, score, n_talks FROM experts WHERE entity = ? ORDER BY rank LIMIT ?",
    params = list(entity, k))
  for (entity in c(paste0("topics/", s), paste0("tag/", s), s)) {
    d <- pick(entity)
    if (nrow(d)) return(as_table(d, "speaker_slug"))
  }
  words <- strsplit(s, "_", fixed = TRUE)[[1]]
  words <- if (any(nchar(words) > 3L)) words[nchar(words) > 3L] else s
  near <- DBI::dbGetQuery(con, paste("SELECT DISTINCT entity FROM experts WHERE",
                                     paste(rep("entity LIKE ?", length(words)), collapse = " OR "), "ORDER BY entity LIMIT 12"),
                          params = as.list(paste0("%", words, "%")))$entity
  message("The archive has no topic called \"", topic, "\".",
          if (length(near)) paste0(" Close: ", paste(unique(gsub("_", " ", sub("^[a-z]+/", "", near))), collapse = ", "), "."))
  as_table(d)
}

#' List talks
#'
#' Every talk of the conference programmes, also those without slides or notes.
#'
#' @inheritParams osqf_search
#' @param limit How many rows at most.
#' @return A data frame, latest year first: `slug`, `year`, `speaker`, `title`, `talk_type`,
#'   `file_ext` (`NA` when there are no slides) and `file_url`.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_browse(year = 2018)
#' options(old)
osqf_browse <- function(year = NULL, speaker = "", limit = 50) {
  limit <- whole(limit, "limit"); w <- talk_filter(year, speaker, "")
  as_table(DBI::dbGetQuery(osqf_connection(), paste0("
    SELECT c.slug, c.year, c.speaker, c.title, c.talk_type, c.file_ext, c.file_url
    FROM talks c WHERE TRUE", w$sql, " ORDER BY c.year DESC, c.slug LIMIT ?"), params = c(w$params, list(limit))), "file_url")
}

#' Ask in SQL
#'
#' Runs one query on the archive. The database is open for reading only.
#'
#' The tables: `talks` (one row a talk), `notes` (the Markdown notes), `chunks` (the pieces search
#' looks through, with their section), `talk_tags`, `related_talks`, `experts`, `paper_links`
#' (papers the slides link to) and `about_info`. `osqf_sql("DESCRIBE talks")` lists the columns of
#' one.
#'
#' @param sql One `SELECT` or `WITH` query, or `SHOW TABLES` or `DESCRIBE`, in 'DuckDB' SQL.
#' @return A data frame.
#' @seealso [osqf_connection()] for more than one query at a time.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_sql("SELECT year, count(*) AS talks FROM talks GROUP BY year ORDER BY year")
#' options(old)
osqf_sql <- function(sql) {
  sql <- one_string(sql, "sql"); con <- osqf_connection()
  as_table(tryCatch(DBI::dbGetQuery(con, sql),
                    error = function(e) stop(first_line(e), call. = FALSE)))
}
