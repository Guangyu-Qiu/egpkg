---
output: github_document
---

<!-- README.md is generated from README.Rmd. Please edit that file -->



# egpkg

<!-- badges: start -->
[![R-CMD-check](https://github.com/UofUEpiBio/egpkg/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/UofUEpiBio/egpkg/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

## Code Coverage

Running `covr::package_coverage()` for the first time produced the following results:

```text
egpkg Coverage: 63.89%
src/rcpp_hello_world.cpp: 0.00%
R/my_plot.R: 36.36%
src/ps_match.cpp: 100.00%
```

The main issues were that no test was created for `rcpp_hello_world`, and I did not notice that the `myplot` function has an `invisible` output; not testing that part left those lines of code uncovered.

After adding the corresponding tests, the coverage became:

```text
egpkg Coverage: 100.00%
R/my_plot.R: 100.00%
src/ps_match.cpp: 100.00%
src/rcpp_hello_world.cpp: 100.00%
```

## AI Disclosure

I used AI to understand the workflow between Rcpp and R packages as well as the assignment steps, while writing the code, documentation, and tests myself—except for the test for the `myplot` function, because I did not understand what `invisible` meant and thought we had to perform some kind of pixel-based test for `myplot`.
