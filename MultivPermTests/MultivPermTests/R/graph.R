#' Graph-Based Two-Sample Test Statistic
#'
#' Computes the proportion of edges connecting observations from the same group.
#'
#' @param dst matrix of pairwise distances.
#' @param ix vector of observation indices.
#' @param sizes vector containing the two group sizes.
#' @param Q threshold for connecting observations with equal or shorter distance.
#' If NULL, Q is calculated as the median of all pairwise distances.
#'
#' @return the graph-based two-sample test statistic.
#' @importFrom stats median
#' @export

GBT <- function(dst, ix, sizes, Q=NULL) {
  n <- sizes[1]
  m <- sizes[2]

  dst <- dst[ix, ix]
  labels <- c(rep(1, n), rep(2, m))

  if (is.null(Q)) Q <- median(dst[upper.tri(dst)])

  edges <- upper.tri(dst) & (dst <= Q)
  same <- outer(labels, labels, "==")

  if (sum(edges) == 0) stop("No edges found")

  return(sum(edges & same) / sum(edges))
}
