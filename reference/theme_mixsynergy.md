# Unified Theme and Style Definitions for synergyMixR Visualizations

This file provides consistent theme and style definitions for all
visualization functions in the synergyMixR package, ensuring
publication-quality graphics with unified aesthetics. Get Unified Theme
for synergyMixR Plots

## Usage

``` r
theme_mixsynergy(base_size = 11, base_family = "")
```

## Arguments

- base_size:

  Base font size (default: 11)

- base_family:

  Base font family (default: "")

## Value

A ggplot2 theme object

## Details

Returns a consistent ggplot2 theme for all package visualizations. Based
on theme_minimal() with customizations for publication quality.

## Examples

``` r
if (FALSE) { # \dontrun{
library(ggplot2)
ggplot(data, aes(x, y)) + geom_point() + theme_mixsynergy()
} # }
```
