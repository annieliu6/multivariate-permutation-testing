#' Multivariate Two-Sample Permutation Test
#'
#' Compares two groups using energy distance, graph-based,
#' and Hotelling's T-squared statistic.
#'
#' @param x data matrix for the first group.
#' @param y data matrix for the second group.
#' @param alpha significance level.
#' @param B number of permutations.
#' @param Q threshold for connecting observations with equal or shorter distance.
#' If NULL, Q is calculated as the median of all pairwise distances.
#' @param method distance metric used for the energy and graph-based tests.
#'
#' @return an object of class perm_test that contains:
#' \itemize{
#'   \item statistic: observed test statistics.
#'   \item perm: matrix of permuted test statistics.
#'   \item p.value: permutation p-values.
#'   \item decision: whether to reject the null hypothesis.
#' }
#'
#' @importFrom stats dist
#' @export
#'
#' @examples
#' set.seed(428)
#' x <- matrix(rnorm(100), ncol=2)
#' y <- matrix(rnorm(100, mean=0.5), ncol=2)
#' fit <- perm_test(x, y, B=100)
#' print(fit)
#' summary(fit)
#' plot(fit)

perm_test <- function(x, y, alpha=0.05, B=1000, Q=NULL, method="euclidean") {
  x <- as.matrix(x)
  y <- as.matrix(y)

  if (ncol(x) != ncol(y) || nrow(x) < 2 || nrow(y) < 2 ||
      !all(is.finite(x)) || !all(is.finite(y)) ||
      length(alpha) != 1 || !is.finite(alpha) || alpha <= 0 || alpha >= 1 ||
      length(B) != 1 || !is.finite(B) || B < 1 || B != floor(B))
    stop("Invalid Input")

  z <- rbind(x, y)
  n <- nrow(z)
  ix <- 1:n
  sizes <- c(nrow(x), nrow(y))
  dst <- as.matrix(dist(z, method))

  T0 <- c(EBT(dst, ix, sizes), GBT(dst, ix, sizes, Q), HT(z, ix, sizes))

  TPerm <- matrix(0, B, 3)
  for (b in 1:B) {
    permindex <- sample(ix)
    TPerm[b, ] <- c(EBT(dst, permindex, sizes), GBT(dst, permindex, sizes, Q),
                    HT(z, permindex, sizes))
  }

  P <- numeric(3)
  for (j in 1:3)
    P[j] <- mean(c(T0[j], TPerm[, j]) >= T0[j])

  decision <- P < alpha

  names(T0) <- colnames(TPerm) <- names(P) <- names(decision) <-
    c("Energy", "Graph", "Hotelling")

  result <- list(statistic=T0, perm=TPerm, p.value=P, decision=decision)
  class(result) <- "perm_test"

  return(result)
}


#' Plot Permutation Test Results
#'
#' Plots the permutation distribution for each test statistic.
#' The red line represents the observed test statistic.
#'
#' @param x an object of class perm_test.
#' @param ... additional arguments (not used).
#'
#' @return three histograms of the permutation distributions, one for each test.
#' @importFrom graphics par hist abline
#' @export

plot.perm_test <- function(x, ...) {
  par(mfrow=c(1, 3))

  for (j in 1:3) {
    hist(x$perm[, j], main=colnames(x$perm)[j],
         xlab="Test Statistic", xlim=range(c(x$perm[, j], x$statistic[j])))
    abline(v=x$statistic[j], col="red", lwd=2)
  }

  par(mfrow=c(1, 1))
}


#' Summarize Permutation Test Results
#'
#' Summarizes the observed and permuted test statistics,
#' p-values, and test decisions.
#'
#' @param object an object of class perm_test.
#' @param ... additional arguments (not used).
#'
#' @return a data frame summarizing the three tests.
#' @importFrom stats sd
#' @export

summary.perm_test <- function(object, ...) {
  result <- data.frame(Statistic = object$statistic,
                       PermMean = colMeans(object$perm),
                       PermSD = apply(object$perm, 2, sd),
                       PValue = object$p.value, Reject = object$decision)
  return(result)
}


#' Print Permutation Test Results
#'
#' Displays the p-value and decision for each test.
#'
#' @param x an object of class perm_test.
#' @param ... additional arguments (not used).
#'
#' @return the original perm_test object as a data frame.
#' @export

print.perm_test <- function(x, ...) {
  result <- data.frame(PValue = x$p.value,
                       Decision = ifelse(x$decision, "Reject H0", "Fail to reject H0"))

  print(result)
}
