
<!-- README.md is generated from README.Rmd. Please edit that file -->

# dotoit

<!-- badges: start -->

<!-- badges: end -->

The ‘dotoit’ package provides a framework for function composition and
operation. It implements the pattern: operation(f(d(x)), g(d(x))) where
d(x) transforms the input, f() and g() are applied to the transformed
data, and operation combines their results.

## Installation

You can install the development version of dotoit from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("mightymetrika/dotoit")
```

## Usage

``` r
library(dotoit)

# Define functions
f <- function(x) x^2
g <- function(x) 3*x + 5  
d <- function(x) x + 1

# Apply dotoit: [(x + 1)^2] * [3*(x + 1) + 5]
result <- dotoit(1:5, f, g, d, "*")
print(result)
#> dotoit Object
#> =============
#> 
#> Number of observations: 5 
#> 
#>  Original Transformed Result
#>         1           2     44
#>         2           3    126
#>         3           4    272
#>         4           5    500
#>         5           6    828
#> 
#> Use summary() for more details or plot() to visualize.
```

## Operations

``` r
# Built-in operations
dotoit(1:3, f, g, d, "*")$y  # Multiplication
#> [1]  44 126 272
dotoit(1:3, f, g, d, "+")$y  # Addition
#> [1] 15 23 33

# Custom operation
custom_op <- function(a, b) a^2 + b^2
dotoit(1:3, f, g, d, custom_op)$y
#> [1] 137 277 545
```

## Methods

``` r
result <- dotoit(1:10, f, g, d, "*")

# Summary statistics
summary(result)
#> Summary of dotoit Object
#> ========================
#> 
#> Number of observations: 10 
#> 
#> Original values (x):
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>    1.00    3.25    5.50    5.50    7.75   10.00 
#> 
#> Transformed values (xt):
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>    2.00    4.25    6.50    6.50    8.75   11.00 
#> 
#> Result values (y):
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>      44     329    1051    1559    2408    4598 
#> 
#> Ranges:
#>   Original:    [1, 10]
#>   Transformed: [2, 11]
#>   Result:      [44, 4598]
#> 
#> Correlations:
#>   x vs xt: 1
#>   x vs y:  0.949
#>   xt vs y: 0.949

# Visualization
plot(result)
```

<img src="man/figures/README-unnamed-chunk-4-1.png" width="100%" />
