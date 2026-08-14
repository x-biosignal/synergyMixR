# Run Single Task for Baselines Sweep

Internal function to run baseline methods for a single parameter
combination.

## Usage

``` r
run_baselines_task_internal(
  p,
  K_true,
  r_true,
  align_basis = TRUE,
  refine_assignments = TRUE,
  verbose = TRUE
)
```

## Arguments

- p:

  Data frame row with parameter values.

- K_true:

  Integer. True number of clusters.

- r_true:

  Integer. True number of synergies.

- align_basis:

  Logical. Whether to align basis vectors.

- refine_assignments:

  Logical. Whether to refine cluster assignments.

- verbose:

  Logical. Print progress.

## Value

Data frame with results.
