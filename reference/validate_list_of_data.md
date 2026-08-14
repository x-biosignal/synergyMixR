# Validate list_of_data Input

Validates that the input is a proper list of matrices with consistent
dimensions suitable for muscle synergy analysis.

## Usage

``` r
validate_list_of_data(
  list_of_data,
  arg_name = "list_of_data",
  min_subjects = 1,
  require_numeric = TRUE
)
```

## Arguments

- list_of_data:

  A list of matrices to validate

- arg_name:

  Character string for the argument name in error messages. Default:
  "list_of_data"

- min_subjects:

  Minimum number of subjects required. Default: 1

- require_numeric:

  Logical. If TRUE, require all elements to be numeric. Default: TRUE

## Value

Invisibly returns TRUE if validation passes

## Examples

``` r
if (FALSE) { # \dontrun{
data <- list(matrix(rnorm(100), 10, 10), matrix(rnorm(100), 10, 10))
validate_list_of_data(data)  # Returns TRUE

validate_list_of_data(list())  # Error: must not be empty
} # }
```
