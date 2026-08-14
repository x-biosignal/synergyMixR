# Plot Reconstruction Error and VAF (Figures 4-6)

Creates visualizations of reconstruction error (SSE) and Variance
Accounted For (VAF) for different methods and conditions.

## Usage

``` r
plot_fig4to6_reconstruction_vaf(df)
```

## Arguments

- df:

  A `data.frame` with columns including VAF and SSE metrics.

## Value

A ggplot object.

## Examples

``` r
if (FALSE) { # \dontrun{
df <- read_all_results("results")
p <- plot_fig4to6_reconstruction_vaf(df)
print(p)
ggsave("figure4to6_VAF.pdf", p, width = 10, height = 8)
} # }
```
