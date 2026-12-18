#' A function that plot two numeric vectors
#'
#' This function takes two numeric vectors, and plots it on a two dimension plain.
#'
#' @param x the first numeric vector, will be represented on the x axis
#' @param y the second numeric vector, will be represented on the y axis
#'
#' @return return the plot of y verses x
#' @importFrom graphics plot
#' @export
#'
#' @examples
#' set.seed(312)
#' x <- rnorm(100)
#' y <- rnorm(100)
#' myplot(x, y)


# Here is the function
myplot <- function(x, y) {

  if (!is.numeric(x) | !is.numeric(y)) {
    stop("x and y must be numeric")
  }

  if (length(x) != length(y)) {
    stop("x and y must have equal length")
  }

  graphics::plot(x, y, col = "blue", pch = 19, cex = 2)

  invisible(
    list(
      x = x,
      y = y
    )
  )

}
