test_that("dotoit works", {

  # Example usage and test functions
  # Define example functions and data
  f_example <- function(x) x^2
  g_example <- function(x) 3*x + 5
  transform_example <- function(x) x + 1
  sample_data <- 1:5

  # Run function
  result <- dotoit(sample_data, f_example, g_example, transform_example, "*")

  # Run expectations
  expect_equal(sample_data, result$x)
  expect_equal(length(sample_data), length(result$xt))
  expect_equal(length(sample_data), length(result$y))
  expect_s3_class(result, "dotoit")
  expect_equal(length(result), 3)
})


# test_that("dotoit methods work",{
#   # Your existing test should still work
#   f <- function(x) x^2
#   g <- function(x) 3*x + 5
#   d <- function(x) x + 1
#   result <- dotoit(1:10, f, g, d, "*")
#
#   expect_
#   print(result)      # Clean tabular output
#   summary(result)    # Detailed statistics
#   plot(result)    # Four-panel visualization
#   plot(result, which = "transformation")  # Just transformation plot
# })

# # Define example functions
# f <- function(x) x^2
# g <- function(x) 3*x + 5
# d <- function(x) x + 1
#
# # With custom operation
# custom_op <- function(a, b) a^2 + b^2
# dotoit(1:3, f, g, d, custom_op)
