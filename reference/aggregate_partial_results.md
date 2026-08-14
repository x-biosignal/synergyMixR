# Aggregate Partial Results from PBS Jobs

Collects and combines results from individual PBS array job tasks.

## Usage

``` r
aggregate_partial_results(
  output_dir,
  pattern = "result_.*\\.rds$",
  remove_partial = FALSE,
  verbose = TRUE
)
```

## Arguments

- output_dir:

  Character. Directory containing partial results.

- pattern:

  Character. Regex pattern for result files.

- remove_partial:

  Logical. If TRUE, remove partial result files after aggregation.

- verbose:

  Logical. Print progress messages.

## Value

Data frame with combined results, or NULL if no results found.

## Examples

``` r
if (FALSE) { # \dontrun{
# After PBS jobs complete
results <- aggregate_partial_results("results_sweep_modelsel")

# View results
head(results)
} # }
```
