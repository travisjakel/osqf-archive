#' papers_cited_lib.R -- the papers a talk's slides cite, as the wiki and the lab show them.
#'
#' One source for both places: 04_render_pages.R puts papers_cited_md() on each talk page,
#' and 18_papers_cited.R writes the same rows as the lab's `papers` extras.
#'
#' Input: _cache/papers_resolve/r1_matches_v2.fst (R1 rule v2: rule D plus shared title
#' words; 73/80 = 0.912 on a sample a model judged, Wilson 0.830 to 0.957; 2026-12-20) and
#' r1_oa_status.fst (OpenAlex open-access status of the DOIs). corrections/papers.csv is
#' applied last: wrong matches leave, missing papers come in. A talk's own paper is shown only
#' when a person has confirmed it there; the matches a model made (R2) are not shown.
#' Without the matches file papers_cited_table() returns NULL and no page gets a section.

suppressPackageStartupMessages({ library(data.table); library(fst) })
source("R/pipeline/corrections_lib.R")

PAPERS_DIR <- "./_cache/papers_resolve"
PAPERS_HEADING <- "## Papers the slides cite"
OWN_HEADING    <- "## Published from this talk"
PAPERS_NOTE <- paste0(
  "Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. ",
  "On a checked sample about 9 in 10 matches were the paper the slide names; ",
  "the check was a language model's reading, not a person's.")

# Crossref titles carry JATS/HTML marks (<i>R</i>, <b>Rcpp</b>, sometimes escaped twice)
pc_clean_title <- function(x) {
  x <- gsub("&lt;", "<", gsub("&gt;", ">", x, fixed = TRUE), fixed = TRUE)
  x <- gsub("&amp;", "&", x, fixed = TRUE)
  x <- gsub("</?[A-Za-z][A-Za-z0-9:-]*[^>]*>", " ", x, perl = TRUE)
  x <- gsub("\\s+", " ", x, perl = TRUE)
  x <- gsub(" ([:;,.?])", "\\1", x, perl = TRUE)
  trimws(x)
}

# "ITZHAK KRINSKY; JASON LEE" -> "Itzhak Krinsky, Jason Lee"; more than three -> "A, B, C et al."
pc_authors <- function(a) {
  vapply(a, function(s) {
    if (is.na(s) || !nzchar(s)) return("")
    p <- trimws(strsplit(s, ";", fixed = TRUE)[[1]]); p <- p[nzchar(p)]
    p <- vapply(p, function(n) {
      if (grepl("[a-z]", n)) return(n)
      w <- strsplit(tolower(n), " ", fixed = TRUE)[[1]]
      paste0(toupper(substr(w, 1, 1)), substring(w, 2), collapse = " ")
    }, character(1), USE.NAMES = FALSE)
    if (length(p) > 3) paste0(paste(p[1:3], collapse = ", "), " et al.") else paste(p, collapse = ", ")
  }, character(1), USE.NAMES = FALSE)
}

#' One row per (talk, work), corrections applied: role "own" first, then the papers the slides
#' cite in their order, then the ones a correction added.
papers_cited_table <- function(dir = PAPERS_DIR, corr = read_corrections()) {
  f <- file.path(dir, "r1_matches_v2.fst")
  if (!file.exists(f)) return(NULL)
  x <- as.data.table(fst::read_fst(f))
  stopifnot(nrow(x) > 0, all(x$status == "matched"))
  x[, key := fifelse(!is.na(doi), paste0("doi:", tolower(doi)), paste0("arxiv:", arxiv_id))]
  stopifnot(!anyNA(x$key), !any(x$key %in% c("doi:", "arxiv:")))
  setorder(x, slug, cit_id)
  x <- x[, .SD[1L], by = .(slug, key)]
  oa_f <- file.path(dir, "r1_oa_status.fst")
  oa <- if (file.exists(oa_f)) unique(as.data.table(fst::read_fst(oa_f))[, .(doi = tolower(doi), is_oa, oa_url)], by = "doi") else
    data.table(doi = character(), is_oa = logical(), oa_url = character())
  x[, doi_l := tolower(doi)]
  x[oa, on = .(doi_l = doi), `:=`(is_oa = i.is_oa, oa_url = i.oa_url)]
  x[, url := fifelse(!is.na(doi), paste0("https://doi.org/", doi), paste0("https://arxiv.org/abs/", arxiv_id))]
  x[, free_url := pc_free_url(url, doi, arxiv_id, is_oa, oa_url)]
  x[, `:=`(title_c = pc_clean_title(title), authors_c = pc_authors(authors),
           venue_c = fifelse(is.na(venue), "", pc_clean_title(venue)),
           how = fifelse(method == "identifier", "identifier on the slide", "matched by search"),
           cited_as = trimws(gsub("\\s+", " ", substr(raw, 1, 300), perl = TRUE)))]
  stopifnot(all(nzchar(x$title_c)), !anyNA(x$year))
  x <- x[, .(slug, cit_id, key, doi, arxiv_id, title = title_c, authors = authors_c, year,
             venue = venue_c, type, url, free_url, how, cited_as)]
  apply_paper_corrections(x, corr, dir)
}

# where the paper can be read free: arXiv papers at their own address, DOIs where OpenAlex knows
pc_free_url <- function(url, doi, arxiv_id, is_oa, oa_url) {
  u <- fifelse(is.na(doi) & !is.na(arxiv_id), url,
               fifelse(!is.na(is_oa) & is_oa & !is.na(oa_url) & grepl("^https?://", oa_url), oa_url, NA_character_))
  fifelse(!is.na(u) & u == url & !is.na(doi), NA_character_, u)
}

#' corrections/papers.csv on top of the matches. A row names the paper only; its title, authors
#' and year come from corrected_meta.fst (19_corrections.R lookup) unless the row gives them.
apply_paper_corrections <- function(tab, corr, dir = PAPERS_DIR) {
  tab <- data.table::copy(tab)[, `:=`(role = "cited", ord = as.numeric(.I))]
  cp <- corr$papers
  id <- function(s, k) paste(s, k)
  here <- id(tab$slug, tab$key)
  out <- cp[verdict == "not_cited"]
  own <- cp[verdict == "own"]
  idle <- out[!id(talk, key) %in% here]
  if (nrow(idle)) cat(sprintf("corrections: %s does not list %s, nothing to remove\n", idle$talk, idle$paper), sep = "")
  add <- cp[verdict == "own" | (verdict == "cited" & !id(talk, key) %in% here)]
  tab <- tab[!here %in% c(id(out$talk, out$key), id(own$talk, own$key))]
  if (nrow(add)) {
    mf <- file.path(dir, "corrected_meta.fst")
    cols <- c("key", "title", "authors", "year", "venue", "type", "is_oa", "oa_url")
    # (a column cannot be named `key` inside data.table(): that is its sort-key argument)
    meta <- if (file.exists(mf)) as.data.table(fst::read_fst(mf))[, ..cols] else
      setnames(data.table(character(), character(), character(), integer(), character(), character(), logical(), character()), cols)
    typed <- nzchar(add$title)
    rec <- meta[match(add$key, meta$key)]
    miss <- !typed & is.na(rec$title)
    if (any(miss)) stop("no record yet of ", paste(add$paper[miss], collapse = ", "), "; run scripts/19_corrections.R lookup")
    new <- data.table(
      slug = add$talk, cit_id = NA_character_, k = add$key,
      doi = fifelse(startsWith(add$key, "doi:"), sub("^doi:", "", add$key), NA_character_),
      arxiv_id = fifelse(startsWith(add$key, "arxiv:"), sub("^arxiv:", "", add$key), NA_character_),
      title = fifelse(typed, add$title, pc_clean_title(rec$title)),
      authors = fifelse(typed, gsub(" *; *", ", ", add$authors), pc_authors(rec$authors)),   # as in a looked-up record
      year = fifelse(typed, suppressWarnings(as.integer(add$year)), as.integer(rec$year)),
      venue = fifelse(typed | is.na(rec$venue), "", pc_clean_title(rec$venue)),
      type = rec$type)
    setnames(new, "k", "key")
    new[, url := fcase(!is.na(doi), paste0("https://doi.org/", doi),
                       !is.na(arxiv_id), paste0("https://arxiv.org/abs/", arxiv_id),
                       rep(TRUE, .N), sub("^url:", "", key))]
    new[, `:=`(free_url = pc_free_url(url, doi, arxiv_id, rec$is_oa, rec$oa_url),
               how = fifelse(add$by == "model", "checked by a model", "checked by a person"), cited_as = "",
               role = fifelse(add$verdict == "own", "own", "cited"), ord = Inf)]
    stopifnot(all(nzchar(new$title)), !anyNA(new$year), all(grepl("^https://", new$url)))
    tab <- rbind(tab, new, use.names = TRUE)
  }
  tab[, second := role != "own"]
  setorder(tab, slug, second, ord)
  tab[, c("ord", "second") := NULL][]
}

pc_md_escape <- function(s) gsub("([][*_`<>])", "\\\\\\1", s, perl = TRUE)

pc_md_items <- function(r) {
  ttl <- sub("[.]$", "", r$title)
  ttl <- paste0(pc_md_escape(ttl), fifelse(grepl("[?!]$", ttl), "", "."))
  paste(sprintf("- %s %s%s(%d)%s. <%s>%s",
    ttl,
    pc_md_escape(r$authors), fifelse(nzchar(r$authors), " ", ""), r$year,
    fifelse(nzchar(r$venue), paste0(", *", pc_md_escape(r$venue), "*"), ""),
    r$url,
    fifelse(is.na(r$free_url), "", paste0(" (free copy: <", r$free_url, ">)"))), collapse = "\n")
}

#' The paper sections for one talk ("" when it has none).
papers_cited_md <- function(slug_, tab) {
  if (is.null(tab)) return("")
  r <- tab[slug == slug_]
  own <- r[role == "own"]; cited <- r[role == "cited"]
  paste0(
    if (nrow(own)) paste0(OWN_HEADING, "\n*Confirmed by a person.*\n\n", pc_md_items(own), "\n\n"),
    if (nrow(cited)) paste0(PAPERS_HEADING, "\n*", PAPERS_NOTE, "*\n\n", pc_md_items(cited), "\n\n"), "")
}
