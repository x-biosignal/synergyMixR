# Plot Synergy Summary

Creates a comprehensive summary plot combining multiple visualization
panels using patchwork. This provides an overview of spatial synergy
structures, temporal activation dynamics, and cluster separability.

## Usage

``` r
plot_synergy_summary(sim, fit = NULL, theme_base_size = 12)
```

## Arguments

- sim:

  A list returned by
  [`simulate_dynamic_synergy_data()`](https://x-biosignal.github.io/synergyMixR/reference/simulate_dynamic_synergy_data.md).

- fit:

  Optional fitted model object (e.g., from MFA/MPCA). Default is NULL.

- theme_base_size:

  Base font size for the plot theme. Default is 12.

## Value

A patchwork object combining multiple ggplot panels.

## Examples

``` r
if (FALSE) { # \dontrun{
sim <- simulate_dynamic_synergy_data(N=30, K=3, r=3, M=8, T_each=200)
plot_synergy_summary(sim)
} # }
```
