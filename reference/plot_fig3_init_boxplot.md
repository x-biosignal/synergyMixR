# Plot Boxplot of ARI for Multiple Initial Seeds (Figure 3)

Creates a boxplot showing the distribution of ARI values across multiple
random initializations.

## Usage

``` r
plot_fig3_init_boxplot(df)
```

## Arguments

- df:

  A `data.frame` with columns `ARI_MFA, ARI_PCA`.

## Value

A ggplot object.

## Examples

``` r
if (FALSE) { # \dontrun{
df <- read_all_results("results")
p <- plot_fig3_init_boxplot(df)
print(p)
ggsave("figure3_boxplot.pdf", p, width = 6, height = 4)
} # }
```
