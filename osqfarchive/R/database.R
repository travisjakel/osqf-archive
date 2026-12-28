# The database: where it is, getting it, and the one connection the package keeps open.

.state <- new.env(parent = emptyenv())

NEEDED <- c("about_info", "chunks", "experts", "notes", "related_talks", "talk_tags", "talks")

#' Download the archive
#'
#' Fetches the archive's database (about 35 MB) from the project's releases on GitHub and
#' keeps it in the package's folder for user data, `tools::R_user_dir("osqfarchive", "data")`.
#' Run it once before the first search, and again whenever you want a newer release. The file
#' in use is replaced only after the new one has arrived whole and has been opened.
#'
#' @param version `"latest"`, or one release such as `"v0.3"`.
#' @param quiet `TRUE` to show no progress.
#' @return The path of the database, invisibly.
#' @seealso [osqf_path()] for using a file you keep somewhere else.
#' @export
#' @examples
#' \dontrun{
#' osqf_download()
#' }
osqf_download <- function(version = "latest", quiet = FALSE) {
  version <- one_string(version, "version")
  base <- getOption("osqfarchive.releases", "https://github.com/travisjakel/osqf-archive/releases")
  url <- if (version == "latest") paste0(base, "/latest/download/notes.duckdb")
         else paste0(base, "/download/", version, "/notes.duckdb")
  dir <- data_dir()
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  part <- tempfile("download", tmpdir = dir, fileext = ".duckdb")
  on.exit(unlink(paste0(part, c("", ".wal"))), add = TRUE)

  old <- options(timeout = max(900, getOption("timeout")))
  on.exit(options(old), add = TRUE)
  got <- tryCatch(utils::download.file(url, part, mode = "wb", quiet = quiet),
                  error = function(e) e, warning = function(w) w)
  if (inherits(got, "condition") || got != 0L)
    stop("The archive could not be downloaded from ", url,
         if (inherits(got, "condition")) paste0(" (", conditionMessage(got), ")"), call. = FALSE)
  check_database(part)

  osqf_disconnect()
  path <- file.path(dir, "notes.duckdb")
  if (!file.rename(part, path))
    stop("The new database could not be put in place of ", path,
         ". Is another R session using it?", call. = FALSE)
  if (!quiet) {
    message("Saved to ", path)
    if (osqf_path() != path)
      message("Note: the package is set to use another file, ", osqf_path(), " (see ?osqf_path)")
  }
  invisible(path)
}

# From version 2 on, duckdb announces the folder it shares with other programs whenever a database
# is opened, unless it is told not to use one. Nothing here needs it.
open_read_only <- function(path) {
  own <- "shared_home" %in% names(formals(duckdb::duckdb))
  DBI::dbConnect(if (own) duckdb::duckdb(shared_home = FALSE) else duckdb::duckdb(), dbdir = path, read_only = TRUE)
}

# opens a file as the archive's and counts its rows against its own record
check_database <- function(path) {
  con <- tryCatch(open_read_only(path),
                  error = function(e) stop("The file is not a DuckDB database this version of duckdb can read (",
                                           first_line(e), ")", call. = FALSE))
  on.exit(DBI::dbDisconnect(con, shutdown = TRUE))
  if (!all(NEEDED %in% DBI::dbListTables(con)))
    stop("The file is not an osqf-archive database.", call. = FALSE)
  n <- DBI::dbGetQuery(con, "SELECT (SELECT count(*) FROM chunks) AS n,
                             (SELECT CAST(value AS BIGINT) FROM about_info WHERE key = 'n_chunks') AS said")
  if (n$n != n$said) stop("The file is not whole: ", n$n, " pieces of text where ", n$said, " belong.", call. = FALSE)
  invisible(TRUE)
}

data_dir <- function() getOption("osqfarchive.dir", tools::R_user_dir("osqfarchive", "data"))

#' Which database file is used
#'
#' Looked up in this order: the option `osqfarchive.db`, the environment variable `OSQF_DB`
#' (the archive's MCP server reads the same one), and the file [osqf_download()] saved.
#'
#' @return `osqf_path()` the path, whether or not the file exists. `osqf_example()` the path of
#'   a small database that comes with the package: a dozen talks, enough to try every function
#'   without downloading anything.
#' @export
#' @examples
#' osqf_path()
#'
#' # try things out on the small one
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_search("robust covariance")
#' options(old)
osqf_path <- function() {
  p <- getOption("osqfarchive.db", Sys.getenv("OSQF_DB"))
  if (is.character(p) && length(p) == 1L && !is.na(p) && nzchar(p)) return(path.expand(p))
  file.path(data_dir(), "notes.duckdb")
}

#' @rdname osqf_path
#' @export
osqf_example <- function() system.file("extdata", "example.duckdb", package = "osqfarchive", mustWork = TRUE)

#' The connection to the database
#'
#' For anything the other functions do not cover: a read-only DBI connection to the archive, for
#' use with DBI or dbplyr. The package opens it when it is first needed and keeps it;
#' `osqf_disconnect()` closes it, and the next call opens it again.
#'
#' In this connection `chunks` leaves out its column of embedding vectors, which most uses do
#' not want printed. The full table is there under its complete name, for example
#' `notes.main.chunks` for a file called `notes.duckdb`.
#'
#' @return `osqf_connection()` a DBI connection; `osqf_disconnect()` nothing.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' DBI::dbListTables(osqf_connection())
#' osqf_disconnect()
#' options(old)
osqf_connection <- function() {
  path <- osqf_path()
  if (!is.null(.state$con) && identical(.state$path, path) && DBI::dbIsValid(.state$con)) return(.state$con)
  osqf_disconnect()
  if (!file.exists(path))
    stop(if (path == file.path(data_dir(), "notes.duckdb"))
           "The archive is not on this computer yet. Run osqf_download() once (about 35 MB)."
         else paste0("There is no file ", path, " (set by the option osqfarchive.db or by OSQF_DB)."), call. = FALSE)
  check_database(path)
  con <- open_read_only(path)
  # the views are temporary: they live in this connection, the file is never written
  db <- DBI::dbQuoteIdentifier(con, DBI::dbGetQuery(con, "SELECT current_database() AS db")$db)
  for (t in DBI::dbGetQuery(con, "SELECT table_name FROM duckdb_columns()
                                  WHERE schema_name = 'main' AND column_name = 'embedding'")$table_name)
    DBI::dbExecute(con, sprintf("CREATE TEMP VIEW %1$s AS SELECT * EXCLUDE (embedding) FROM %2$s.main.%1$s", t, db))
  .state$con <- con
  .state$path <- path
  con
}

#' @rdname osqf_connection
#' @export
osqf_disconnect <- function() {
  if (!is.null(.state$con) && DBI::dbIsValid(.state$con)) DBI::dbDisconnect(.state$con, shutdown = TRUE)
  .state$con <- NULL
  invisible(NULL)
}

.onUnload <- function(libpath) osqf_disconnect()

#' What the archive holds
#'
#' @return A data frame with the columns `key` and `value`: the release and its date, how many
#'   talks and notes it holds, where they come from and the terms of use.
#' @export
#' @examples
#' old <- options(osqfarchive.db = osqf_example())
#' osqf_about()
#' options(old)
osqf_about <- function() as_table(DBI::dbGetQuery(osqf_connection(), "SELECT key, value FROM about_info"))
