# Validate Model Parameters

Validates parameters K (number of clusters), r (number of
synergies/factors), and max_iter (maximum iterations).

## Usage

``` r
validate_model_params(
  K = NULL,
  r = NULL,
  max_iter = NULL,
  n_init = NULL,
  tol = NULL
)
```

## Arguments

- K:

  Number of clusters. Must be a positive integer.

- r:

  Number of synergies/factors. Must be a positive integer.

- max_iter:

  Maximum number of iterations. Must be a positive number.

- n_init:

  Number of initializations. Must be a positive integer if provided.

- tol:

  Convergence tolerance. Must be a positive number if provided.

## Value

Invisibly returns TRUE if validation passes

## Examples

``` r
if (FALSE) { # \dontrun{
validate_model_params(K = 2, r = 3, max_iter = 100)  # OK
validate_model_params(K = 0, r = 3, max_iter = 100)  # Error
validate_model_params(K = 2.5, r = 3, max_iter = 100)  # Error
} # }
```
