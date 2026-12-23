#' Simulation Study for Permutation Tests
#'
#' Estimates the type I error and power of the three permutation tests
#' under different simulation scenarios.
#'
#' @param M number of Monte Carlo simulations per scenario.
#' @param B number of permutations per test.
#' @param n sample size of the first group.
#' @param m sample size of the second group.
#' @param d number of variables.
#' @param alpha significance level.
#' @param method distance metric used for the energy and graph-based tests.
#'
#' @return a matrix of rejection rates for the three tests
#' under the null, mean, and covariance scenarios.
#'
#' @importFrom stats rnorm
#' @export
#'
#' @examples
#' set.seed(428)
#' sim_test(M=10, B=100)

sim_test <- function(M=500, B=100, n=50, m=50, d=4, alpha=0.05, method="euclidean") {

  results <- matrix(0, 3, 3)
  rownames(results) <- c("Energy", "Graph", "Hotelling")
  colnames(results) <- c("null", "mean", "covariance")

  for (s in colnames(results)) {

    reject <- matrix(0, M, 3)

    for (i in 1:M) {
      x <- matrix(rnorm(n*d), n, d)

      if (s == "null") y <- matrix(rnorm(m*d), m, d)
      else if (s == "mean") y <- matrix(rnorm(m*d, mean=0.5), m, d)
      else y <- matrix(rnorm(m*d, sd=sqrt(2)), m, d)

      fit <- perm_test(x, y, alpha, B, NULL, method)
      reject[i, ] <- fit$decision
    }

    results[, s] <- colMeans(reject)
  }

  return(results)
}
