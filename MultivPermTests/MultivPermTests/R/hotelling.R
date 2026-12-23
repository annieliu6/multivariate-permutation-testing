#' Hotelling's T-Squared Test Statistic
#'
#' Computes Hotelling's T-squared statistic to compare
#' the mean vectors of two groups.
#'
#' @param z matrix of the pooled observations.
#' @param ix vector of observation indices.
#' @param sizes vector containing the two group sizes.
#'
#' @return Hotelling's T-squared test statistic.
#' @importFrom stats cov
#' @export

HT <- function(z, ix, sizes) {
  n <- sizes[1]
  m <- sizes[2]

  x <- z[ix[1:n], , drop=FALSE]
  y <- z[ix[(n+1):(n+m)], , drop=FALSE]

  d <- colMeans(x) - colMeans(y)
  S <- ((n-1)*cov(x) + (m-1)*cov(y)) / (n+m-2)

  return(as.numeric(n*m/(n+m) * t(d) %*% solve(S) %*% d))
}
