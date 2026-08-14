# Plot ARI vs. Separation/Noise (Figure 1)

Creates a faceted plot showing ARI (Adjusted Rand Index) values for MFA
and MPCA across different separation and noise conditions.

## Usage

``` r
plot_fig1_ARI(df)
```

## Arguments

- df:

  A `data.frame` with columns
  `K_true, r_true, N, M, sep, noise, ARI_MFA, ARI_PCA`.

## Value

A ggplot object.

## Examples

``` r
if (FALSE) { # \dontrun{
df <- read_all_results("results")
p <- plot_fig1_ARI(df)
print(p)
ggsave("figure1_ARI.pdf", p, width = 8, height = 6)
} # }
```
