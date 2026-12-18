test_that("Equal results", {
  expect_equal(rcpp_hello_world(), list(c("foo","bar"),c(0,1)))
})
