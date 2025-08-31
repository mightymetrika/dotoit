#' Apply Two Functions to Transformed Input and Combine Results
#'
#' The `dotoit` function applies a transformation to input data, then applies two
#' functions to the transformed data, and combines their results using a specified operation.
#' This implements the pattern: operation(f(d(x)), g(d(x))) where d is the transformation.
#'
#' @param x A numeric vector of input values
#' @param f A function to apply to the transformed input
#' @param g A second function to apply to the transformed input
#' @param d A transformation function to apply to x before applying f and g
#' @param operation A character string specifying the operation ("*", "+", "-", "/")
#'   or a custom function that takes two arguments. Default is "*"
#'
#' @return An object of class "dotoit" containing:
#' \describe{
#'   \item{x}{The original input values}
#'   \item{xt}{The transformed input values (d(x))}
#'   \item{y}{The final results after applying f and g to xt and combining with operation}
#' }
#'
#' @examples
#' # Define example functions
#' f <- function(x) x^2
#' g <- function(x) 3*x + 5
#' d <- function(x) x + 1
#'
#' # Apply dotoit
#' dotoit(1:5, f, g, d, "*")
#'
#' # With custom operation
#' custom_op <- function(a, b) a^2 + b^2
#' dotoit(1:3, f, g, d, custom_op)
#'
#' @export
dotoit <- function(x, f, g, d, operation = "*") {

  # Apply transformation function to x first
  xt <- d(x)

  # Create the composite function that applies the transformation and operation
  composite_func <- function(x, xt) {

    # Apply f and g to the transformed x
    f_result <- f(xt)
    g_result <- g(xt)

    # Apply the operation
    # if (operation == "*") {
    #   f_g <- f_result * g_result
    # } else if (operation == "+") {
    #   f_g <- f_result + g_result
    # } else if (operation == "-") {
    #   f_g <- f_result - g_result
    # } else if (operation == "/") {
    #   f_g <- f_result / g_result
    # } else if (is.function(operation)) {
    #   f_g <- operation(f_result, g_result)
    # } else {
    #   stop("operation must be one of '*', '+', '-', '/' or a function")
    # }
    if (is.function(operation)) {
      f_g <- operation(f_result, g_result)
    } else if (operation == "*") {
      f_g <- f_result * g_result
    } else if (operation == "+") {
      f_g <- f_result + g_result
    } else if (operation == "-") {
      f_g <- f_result - g_result
    } else if (operation == "/") {
      f_g <- f_result / g_result
    } else {
      stop("operation must be one of '*', '+', '-', '/' or a function")
    }

    # Return transformed input and output
    result <- list("x" = x, "xt" = xt, "y" = f_g)
    class(result) <- "dotoit"
    return(result)

  }

  # Apply the composite function
  composite_func(x, xt)
}

#' Print Method for dotoit Objects
#'
#' @param x A dotoit object
#' @param ... Additional arguments (currently unused)
#' @export
print.dotoit <- function(x, ...) {
  cat("dotoit Object\n")
  cat("=============\n\n")

  n <- length(x$x)
  cat("Number of observations:", n, "\n\n")

  # Show first few values if there are many
  if (n <= 6) {
    df_display <- data.frame(
      Original = x$x,
      Transformed = x$xt,
      Result = x$y
    )
    print(df_display, row.names = FALSE)
  } else {
    df_display <- data.frame(
      Original = c(x$x[1:3], "...", x$x[(n-2):n]),
      Transformed = c(x$xt[1:3], "...", x$xt[(n-2):n]),
      Result = c(x$y[1:3], "...", x$y[(n-2):n])
    )
    print(df_display, row.names = FALSE)
  }

  cat("\nUse summary() for more details or plot() to visualize.\n")
  invisible(x)
}

#' Summary Method for dotoit Objects
#'
#' @param object A dotoit object
#' @param ... Additional arguments (currently unused)
#' @export
summary.dotoit <- function(object, ...) {
  cat("Summary of dotoit Object\n")
  cat("========================\n\n")

  n <- length(object$x)
  cat("Number of observations:", n, "\n\n")

  # Summary statistics for each component
  cat("Original values (x):\n")
  print(summary(object$x))
  cat("\n")

  cat("Transformed values (xt):\n")
  print(summary(object$xt))
  cat("\n")

  cat("Result values (y):\n")
  print(summary(object$y))
  cat("\n")

  # Additional statistics
  cat("Ranges:\n")
  cat("  Original:    [", min(object$x), ", ", max(object$x), "]\n", sep = "")
  cat("  Transformed: [", min(object$xt), ", ", max(object$xt), "]\n", sep = "")
  cat("  Result:      [", min(object$y), ", ", max(object$y), "]\n", sep = "")
  cat("\n")

  # Correlation information
  if (n > 1) {
    cor_x_xt <- stats::cor(object$x, object$xt)
    cor_x_y <- stats::cor(object$x, object$y)
    cor_xt_y <- stats::cor(object$xt, object$y)

    cat("Correlations:\n")
    cat("  x vs xt: ", round(cor_x_xt, 3), "\n", sep = "")
    cat("  x vs y:  ", round(cor_x_y, 3), "\n", sep = "")
    cat("  xt vs y: ", round(cor_xt_y, 3), "\n", sep = "")
  }

  invisible(object)
}

#' Plot Method for dotoit Objects
#'
#' @param x A dotoit object
#' @param which A character vector specifying which plots to create. Options are:
#'   "all" (default), "transformation", "results", "comparison"
#' @param ... Additional arguments passed to plot()
#' @export
plot.dotoit <- function(x, which = "all", ...) {

  # Set up plotting parameters
  old_par <- graphics::par(no.readonly = TRUE)
  on.exit(graphics::par(old_par))

  if (which == "all") {
    graphics::par(mfrow = c(2, 2))
    plot_transformation(x, ...)
    plot_results(x, ...)
    plot_comparison(x, ...)
    plot_residuals(x, ...)
  } else if (which == "transformation") {
    plot_transformation(x, ...)
  } else if (which == "results") {
    plot_results(x, ...)
  } else if (which == "comparison") {
    plot_comparison(x, ...)
  } else {
    stop("which must be one of 'all', 'transformation', 'results', or 'comparison'")
  }

  invisible(x)
}

# Helper functions for plotting
plot_transformation <- function(x, ...) {
  plot(x$x, x$xt,
       main = "Transformation: x to xt",
       xlab = "Original (x)",
       ylab = "Transformed (xt)",
       pch = 16, col = "blue", ...)
  graphics::lines(x$x, x$xt, col = "blue", lty = 2)
}

plot_results <- function(x, ...) {
  plot(x$xt, x$y,
       main = "Results: xt to y",
       xlab = "Transformed (xt)",
       ylab = "Result (y)",
       pch = 16, col = "red", ...)
  graphics::lines(x$xt, x$y, col = "red", lty = 2)
}

plot_comparison <- function(x, ...) {
  plot(x$x, x$y,
       main = "Overall: x to y",
       xlab = "Original (x)",
       ylab = "Result (y)",
       pch = 16, col = "darkgreen", ...)
  graphics::lines(x$x, x$y, col = "darkgreen", lty = 2)
}

plot_residuals <- function(x, ...) {
  # Simple residual-like plot showing deviations from linear relationship
  if (length(x$x) > 2) {
    lm_fit <- stats::lm(x$y ~ x$x)
    residuals <- stats::residuals(lm_fit)
    plot(x$x, residuals,
         main = "Residuals from Linear Fit",
         xlab = "Original (x)",
         ylab = "Residuals",
         pch = 16, col = "purple", ...)
    graphics::abline(h = 0, col = "gray", lty = 2)
  } else {
    plot(1, 1, type = "n", main = "Residuals (Need > 2 points)")
    graphics::text(1, 1, "Need more than 2 data points\nfor residual analysis")
  }
}
