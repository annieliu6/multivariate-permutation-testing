# Multivariate Two-Sample Permutation Tests

**Course:** STAT 428 | University of Illinois Urbana-Champaign | Fall 2026

## Project Overview

This project implements and compares three permutation-based statistical tests for detecting differences between two multivariate samples.

We developed a custom R package, MultivPermTests, and evaluated the performance of the three methods through Monte Carlo simulations, sensitivity analysis, and an application to the Palmer Penguins dataset.

## Statistical Methods

- **Energy Distance Test:** Compares within-group and between-group distances to detect differences in distributions.
- **Graph-Based Test:** Uses pairwise distances to construct a graph and evaluates the proportion of edges connecting observations from the same group.
- **Hotelling's T-Squared Test:** Compares multivariate means while accounting for covariance among variables.

All three methods use permutation-based p-values obtained by randomly shuffling group assignments while preserving sample sizes.

## R Package

The MultivPermTests package (version 0.1.0) provides reusable functions for statistical testing, simulation, and visualization.

| Function | Description |
|---|---|
| `EBT()` | Energy distance statistic |
| `GBT()` | Graph-based test statistic |
| `HT()` | Hotelling's T-squared statistic |
| `perm_test()` | Performs all three permutation tests |
| `sim_test()` | Evaluates test performance through simulation |
| `plot()` | Visualizes permutation distributions |
| `summary()` | Summarizes test statistics and permutation results |
| `print()` | Displays p-values and hypothesis testing decisions |

## Monte Carlo Simulation

We conducted 500 simulations per scenario to evaluate Type I error rates and statistical power under three conditions:

- Equal distributions
- Different means
- Different covariance matrices

The initial simulation used two samples of 50 observations, four dimensions, 100 permutations per test, and a significance level of 0.05.

### Simulation Results

| Method | Type I Error | Mean Shift Power | Covariance Shift Power |
|---|---:|---:|---:|
| Energy Distance | 0.060 | 0.988 | 0.442 |
| Graph-Based | 0.076 | 0.948 | 0.798 |
| Hotelling's T-Squared | 0.058 | 0.992 | 0.048 |

All three methods demonstrated high power for detecting mean differences. The graph-based test performed best under covariance shifts, while Hotelling's T-squared was primarily sensitive to mean differences.

## Sensitivity Analysis

We examined how test performance changed under different settings:

- Number of permutations: 50, 100, 200, 500, and 1,000
- Distance metrics: Euclidean (L2) and Manhattan (L1)

Increasing the number of permutations improved p-value resolution but increased computational cost. The simulations showed limited additional power improvements beyond approximately 200 permutations.

Euclidean distance demonstrated higher power than Manhattan distance for detecting covariance differences in the simulated scenarios.

## Real-World Application: Palmer Penguins

### Research Question

Do Adélie penguins from Dream Island and Torgersen Island differ in their physical characteristics when multiple measurements are considered together?

### Dataset

- Source: Palmer Penguins dataset
- Dream Island: 56 penguins
- Torgersen Island: 51 penguins
- Measurements: bill length, bill depth, flipper length, and body mass

Measurements were standardized before testing to account for differences in units and scales.

### Permutation Test Results

| Method | P-Value |
|---|---:|
| Energy Distance | 0.741 |
| Graph-Based | 0.705 |
| Hotelling's T-Squared | 0.683 |

None of the three tests found statistically significant evidence of differences between the islands.

Additional analyses examined differences by sex and relative body size. Although males and females differed significantly in their physical characteristics, comparisons within each sex did not reveal significant island differences.

## Technologies Used

- R
- R Markdown
- Monte Carlo Simulation
- Multivariate Statistical Analysis
- S3 Object-Oriented Programming
- R Package Development
- roxygen2
- palmerpenguins

## Installation

Install the custom R package from the included source archive:

```r
install.packages(
  "MultivPermTests_0.1.0.tar.gz",
  repos = NULL,
  type = "source"
)

library(MultivPermTests)
```

## Example Usage

```r
set.seed(123)

x <- matrix(rnorm(100), nrow = 25, ncol = 4)
y <- matrix(rnorm(100, mean = 0.5),
            nrow = 25, ncol = 4)

result <- perm_test(x, y, B = 1000)

print(result)
summary(result)
plot(result)
```

## Repository Structure

- `MultivPermTests/` — R package source code and documentation
- `MultivPermTests_0.1.0.tar.gz` — Installable R package
- `Questions 1-3 Report.Rmd` — Implementation, simulation, and sensitivity analysis
- `Questions 1-3 Report.pdf` — Statistical methods and simulation report
- `Question 4 Report.Rmd` — Palmer Penguins analysis source code
- `Question 4 Report - Palmer Penguins.pdf` — Real-world application report
- `Presentation Slides.Rmd` — Presentation source code
- `Comparing Two Groups Using Multivariate Permutation Tests.pdf` — Final presentation

## Limitations

- Simulation results depend on the selected distributions, sample sizes, and dimensions.
- Permutation testing can be computationally expensive.
- Hotelling's T-squared requires an invertible pooled covariance matrix.
- The penguin analysis considers only four physical measurements and does not account for factors such as age or year.
- Failure to reject the null hypothesis does not establish that two distributions are identical.

## Contributors

- Zhiyou (Annie) Liu
- Dingming Yang

University of Illinois Urbana-Champaign

## References

Horst, A. M., Hill, A. P., & Gorman, K. B. (2020).
palmerpenguins: Palmer Archipelago (Antarctica) penguin data.

https://doi.org/10.5281/zenodo.3960218

## Acknowledgments

ChatGPT was used to assist with debugging, visualization formatting, and report refinement.
