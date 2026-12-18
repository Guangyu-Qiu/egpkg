test_that("Numeric input", {
  y <- rnorm(100)
  expect_error(my_plot("a",y), "x and y must be numeric")
})

test_that("Unequal length", {
  x <- rnorm(50)
  y <- rnorm(100)
  expect_error(my_plot(x,y), "x and y must have equal length")
})
