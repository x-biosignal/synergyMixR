# Plot Summary Comparison for Parameter Sweep

Creates a bar plot comparing method performance across all parameter
combinations, showing mean performance with error bars.

## Usage

``` r
plot_sweep_summary(
  aggregated_df,
  metric = "ARI",
  facet_by = "model_type",
  summary = "mean_sd"
)
```

## Arguments

- aggregated_df:

  Data frame with aggregated results from
  [`run_param_sweep()`](https://x-biosignal.github.io/synergyMixR/reference/run_param_sweep.md).
  Must contain columns: Method, model_type, and the specified metric
  columns.

- metric:

  Character. Metric to plot. One of "ARI", "VAF", "BIC", "SSE". Default
  is "ARI".

- facet_by:

  Character. Variable to facet by. One of "model_type" or "Method".
  Default is "model_type".

- summary:

  Character. Type of summary to show. One of "mean_sd" (mean +/- sd) or
  "min_max" (min to max range). Default is "mean_sd".

## Value

A ggplot2 object

## Examples

``` r
if (FALSE) { # \dontrun{
library(synergyMixR)
results <- run_param_sweep(test = TRUE, cores = 2)

# Plot overall ARI comparison
p <- plot_sweep_summary(results$aggregated_results, metric = "ARI")
print(p)
} # }
```
