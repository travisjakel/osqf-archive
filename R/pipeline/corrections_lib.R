#' corrections_lib.R -- the corrections/ tables, applied last, so a checked fact wins.
#'
#' corrections/talks.csv    one corrected field of one talk a row: title, speaker, slides
#' corrections/papers.csv   one paper of one talk a row: cited, not_cited, own
#' `by` is a person's name or "model" (a language model's reading). Where both corrected the
#' same thing the person's row is used. corrections/check.py is the full check of the tables;
#' here a table that breaks the rules the code depends on stops the build.
#'
#' Who applies what: 01 (slides, before the downloads), 04 (titles, speakers), 07 (the same,
#' in the release database), papers_cited_lib.R (papers), lab_common.R (the lab's titles).

suppressPackageStartupMessages(library(data.table))

CORR_DIR <- Sys.getenv("OSQF_CORR_DIR", "./corrections")   # another folder: tests only
# The form behind "Something wrong?". OSQF_REPORT_URL points a fork's pages at its own
# repository; set to an empty string it leaves the links out.
CORR_REPORT_URL <- Sys.getenv("OSQF_REPORT_URL", unset = "https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml")

# read.csv, not fread: fread leaves a doubled quote inside a quoted field doubled, so a title
# with quotation marks came back wrong (2026-12-28). Neither reader fails on a quote that never
# closes, they drop rows; so the quotes and the rows are counted here first.
corr_read <- function(path, cols) {
  empty <- setnames(as.data.table(matrix(character(), 0L, length(cols))), cols)
  if (!file.exists(path)) return(empty)
  txt <- rawToChar(readBin(path, "raw", file.size(path))); Encoding(txt) <- "UTF-8"
  if (lengths(regmatches(txt, gregexpr("\"", txt, fixed = TRUE))) %% 2L)
    stop(basename(path), ": a quotation mark is never closed; run corrections/check.py")
  bare <- strsplit(gsub("\"[^\"]*\"", "q", txt), "\r?\n")[[1]]
  n <- sum(grepl("[^,[:space:]]", bare)) - 1L
  x <- suppressWarnings(utils::read.csv(path, colClasses = "character", na.strings = character(),
                                        check.names = FALSE, fileEncoding = "UTF-8-BOM"))
  if (!identical(names(x), cols)) stop(basename(path), ": the columns must be ", paste(cols, collapse = ","))
  if (nrow(x) != n) stop(basename(path), ": read ", nrow(x), " of ", n, " rows; run corrections/check.py")
  if (n) as.data.table(lapply(x, enc2utf8)) else empty
}

# one row per key; a person's row before a model's
corr_pick <- function(x, key) {
  if (!nrow(x)) return(x)
  x <- x[order(by == "model")]
  if (anyDuplicated(x, by = c(key, "by"))) stop("two corrections of the same thing by the same hand; run corrections/check.py")
  unique(x, by = key)
}

#' "doi:10.1/x", "arxiv:1212.0703" or "url:https://...": the key papers_cited_table() uses.
corr_paper_key <- function(paper) {
  fcase(grepl("^10\\.", paper), paste0("doi:", tolower(paper)),
        grepl("^arXiv:", paper), paste0("arxiv:", sub("v[0-9]+$", "", sub("^arXiv:", "", paper))),
        grepl("^https://", paper), paste0("url:", paper))
}

read_corrections <- function(dir = CORR_DIR) {
  talks <- corr_read(file.path(dir, "talks.csv"), c("talk", "field", "value", "by", "source", "note"))
  papers <- corr_read(file.path(dir, "papers.csv"), c("talk", "paper", "verdict", "by", "source", "note", "title", "authors", "year"))
  if (!all(talks$field %in% c("title", "speaker", "slides"))) stop("talks.csv: unknown field; run corrections/check.py")
  if (!all(papers$verdict %in% c("cited", "not_cited", "own"))) stop("papers.csv: unknown verdict; run corrections/check.py")
  if (nrow(papers[verdict == "own" & by == "model"])) stop("papers.csv: own needs a person; run corrections/check.py")
  papers[, key := corr_paper_key(paper)]
  if (anyNA(papers$key)) stop("papers.csv: a paper that is no DOI, arXiv number or link; run corrections/check.py")
  list(talks = corr_pick(talks, c("talk", "field")), papers = corr_pick(papers, c("talk", "key")))
}

#' Titles and speakers of a manifest-shaped table (slug, title, speaker_raw, speaker_slug).
#' A talk keeps its slug whatever its speaker's name becomes: links and ids do not move.
#' slugify_speaker() is 00_helpers.R's.
apply_talk_corrections <- function(m, corr = read_corrections()) {
  m <- data.table::copy(m)
  tl <- corr$talks[field == "title"]; sp <- corr$talks[field == "speaker"]
  i <- match(tl$talk, m$slug); m[i[!is.na(i)], title := tl$value[!is.na(i)]]
  i <- match(sp$talk, m$slug)
  if (any(!is.na(i))) m[i[!is.na(i)], `:=`(speaker_raw = sp$value[!is.na(i)],
                                           speaker_slug = vapply(sp$value[!is.na(i)], slugify_speaker, ""))]
  m[]
}

#' Links to slides, in a manifest-shaped table before its files are downloaded.
apply_slide_corrections <- function(m, corr = read_corrections()) {
  m <- data.table::copy(m)
  sl <- corr$talks[field == "slides"]
  i <- match(sl$talk, m$slug); k <- !is.na(i)
  if (any(k)) m[i[k], `:=`(file_url = sl$value[k], file_ext = tolower(tools::file_ext(sub("[?#].*$", "", sl$value[k]))))]
  m[]
}

#' The address of the correction form, filled in for one talk (and one paper).
corr_report_url <- function(slug, paper = NULL, base = CORR_REPORT_URL) {
  if (!nzchar(base)) return("")
  enc <- function(x) utils::URLencode(x, reserved = TRUE)
  paste0(base, "&title=", enc(paste("Correction:", slug)), "&talk=", enc(slug),
         if (length(paper)) paste0("&paper=", enc(paper)))
}

#' The last line of a talk page ("" when links are switched off).
corr_report_md <- function(slug, has_slides = TRUE) {
  u <- corr_report_url(slug)
  if (!nzchar(u)) return("")
  if (has_slides) sprintf("Something wrong or missing on this page? [Tell us](%s).", u)
  else sprintf("Do you have the slides for this talk, or is something here wrong? [Tell us](%s).", u)
}
