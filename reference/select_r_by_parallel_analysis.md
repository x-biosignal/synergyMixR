# Select Optimal r Using Parallel Analysis

Internal function that implements Parallel Analysis for global FA or
PPCA models.

## Usage

``` r
select_r_by_parallel_analysis(
  list_of_data,
  rvec,
  model,
  n_permutations,
  verbose
)
```

## Arguments

- list_of_data:

  A list of N matrices, each (T_i x M).

- rvec:

  Vector of candidate r values.

- model:

  Model type: "PPCA" or "FA".

- n_permutations:

  Number of permutations.

- verbose:

  Logical for diagnostic output.

## Value

A list with r_global, summary, pa_curve, diagnostics.
