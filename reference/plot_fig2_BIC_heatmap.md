# Plot BIC Heatmap for a Subset (Figure 2)

Creates a heatmap of BIC values for a specific subset of conditions.

## Usage

``` r
plot_fig2_BIC_heatmap(df)
```

## Arguments

- df:

  A `data.frame` with columns including
  `N, M, sep, noise, K_true, r_true, BIC_MFA`.

## Value

A ggplot object.

## Examples

``` r
if (FALSE) { # \dontrun{
df <- read_all_results("results")
p <- plot_fig2_BIC_heatmap(df)
print(p)
ggsave("figure2_BIC.pdf", p, width = 6, height = 5)
} # }
```
