test_that("Numeric input", {
  y <- rnorm(100)
  expect_error(myplot("a",y), "x and y must be numeric")
})

test_that("Unequal length", {
  x <- rnorm(50)
  y <- rnorm(100)
  expect_error(myplot(x,y), "x and y must have equal length")
})
