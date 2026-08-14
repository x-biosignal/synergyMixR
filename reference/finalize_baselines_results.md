# Finalize and Save Baseline Results

Helper function to save raw results, aggregate, and compute win rates.

## Usage

``` r
finalize_baselines_results(
  all_results,
  output_dir,
  start_time = NULL,
  verbose = TRUE
)
```

## Arguments

- all_results:

  Data frame with all results.

- output_dir:

  Output directory.

- start_time:

  Optional start time for timing calculation.

- verbose:

  Logical for verbose output.

## Value

Invisibly returns list with results.
