test_that("Numeric input", {
  y <- rnorm(100)
  expect_error(myplot("a",y), "x and y must be numeric")
})

test_that("Unequal length", {
  x <- rnorm(50)
  y <- rnorm(100)
  expect_error(myplot(x,y), "x and y must have equal length")
})


test_that("Invisible result", {
  x <- 1:5
  y <- 1:5
  res <- myplot(x, y)
  expect_equal(res, list(x = x, y = y))
})
