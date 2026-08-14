# Run Single Baseline Task

Runs a single baseline comparison task. Used by PBS workers and future
backends.

## Usage

``` r
run_single_task_baselines(
  task_id,
  param_grid_file,
  output_dir,
  align_basis = TRUE,
  refine_assignments = TRUE,
  verbose = TRUE
)
```

## Arguments

- task_id:

  Task ID (1-indexed).

- param_grid_file:

  Path to RDS file containing parameter grid.

- output_dir:

  Output directory for results.

- align_basis:

  Logical for basis alignment.

- refine_assignments:

  Logical for assignment refinement.

- verbose:

  Logical for verbose output.

## Value

Invisibly returns the result data frame.
