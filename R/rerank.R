# rerank.R -- the reranking step of osqf_query(), in its "off" form.
#
# osqf_query() ends by handing its nomic results to rerank_rows(). The
# maintainer's own setup can put a reranker behind that call; this public build
# ships none, so the result is always the nomic (cosine) order. The two functions
# keep the same arguments, so adding a reranker later means replacing this file
# only.
#
#   rerank_fetch_n(backend, k, candidates)   how many hits to fetch
#   rerank_rows(res, query, backend, k, ...) add nomic_rank, keep the top k
#
# attr(result, "rerank") is "none". Asking for any other backend gives a warning
# and the nomic order, never an error.

.rerank_is_off <- function(backend) {
  b <- tolower(as.character(if (is.null(backend) || !length(backend)) "none" else backend))[1]
  b %in% c("none", "off", "false", "")
}

#' How many nomic hits a query should fetch. With no reranker that is `k`.
rerank_fetch_n <- function(backend, k, candidates = 20L) as.integer(k)

#' Keep the top k rows in nomic order and record that no reranker ran.
#' `res` is the nomic result in nomic order. Adds `nomic_rank`.
rerank_rows <- function(res, query, backend, k, chars = 1200L, allow_cloud = FALSE, who = "query") {
  res <- data.table::as.data.table(res)
  if (nrow(res)) res[, nomic_rank := seq_len(.N)]
  if (!.rerank_is_off(backend))
    warning(sprintf("[%s] rerank '%s' is not available in this build; returning nomic order",
                    who, as.character(backend)[1]), call. = FALSE)
  res <- res[seq_len(min(.N, as.integer(k)))]
  data.table::setattr(res, "rerank", "none")
  res[]
}
