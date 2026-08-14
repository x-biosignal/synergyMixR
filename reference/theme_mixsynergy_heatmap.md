# Get Unified Heatmap Theme for synergyMixR

Returns a specialized theme for heatmap visualizations with minimal grid
lines.

## Usage

``` r
theme_mixsynergy_heatmap(base_size = 11, base_family = "")
```

## Arguments

- base_size:

  Base font size (default: 11)

- base_family:

  Base font family (default: "")

## Value

A ggplot2 theme object optimized for heatmaps

## Examples

``` r
if (FALSE) { # \dontrun{
library(ggplot2)
ggplot(data, aes(x, y, fill = value)) + 
  geom_tile() + 
  theme_mixsynergy_heatmap()
} # }
```
