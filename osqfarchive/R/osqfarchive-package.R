#' osqfarchive: search and query the 'osQF' and 'R/Finance' talk archive
#'
#' Notes on the talks of fifteen conferences, 2009 to 2025, as data. Start with [osqf_download()], once;
#' then [osqf_search()] finds talks, [osqf_talk()] reads one, [osqf_related()] and
#' [osqf_experts()] lead on from there, [osqf_browse()] lists the programme and [osqf_sql()]
#' answers the rest.
#'
#' A language model wrote the notes from each talk's slides, so check what matters against the
#' slides; `file_url` leads to them. Something wrong? Every talk's page on GitHub ends with a link
#' to a short form, and <https://github.com/travisjakel/osqf-archive/blob/main/CONTRIBUTING.md>
#' says how corrections work.
#'
#' The notes are published under CC BY 4.0. Speakers' quotations and slides stay with their
#' authors: when you rely on what a talk says, cite the talk. `citation("osqfarchive")` cites the
#' archive.
#'
#' @keywords internal
"_PACKAGE"
