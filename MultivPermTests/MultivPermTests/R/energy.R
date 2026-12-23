#' Energy Distance Test Statistic
#'
#' Computes the energy distance test statistic for two groups.
#'
#' @param dst matrix of pairwise distances.
#' @param ix vector of observation indices.
#' @param sizes vector containing the two group sizes.
#'
#' @return the energy distance test statistic.
#' @export

EBT <- function(dst, ix, sizes) {
  n <- sizes[1]
  m <- sizes[2]
  ii <- ix[1:n]
  jj <- ix[(n+1):(n+m)]

  w <- n * m / (n + m)
  m12 <- mean(dst[ii, jj])
  m11 <- mean(dst[ii, ii])
  m22 <- mean(dst[jj, jj])

  return(w * (2 * m12 - m11 - m22))
}
