# Get Unified Color Scale for Discrete Categories

Returns a consistent color scale for discrete categories using viridis.

## Usage

``` r
scale_color_mixsynergy(option = "viridis", ...)
```

## Arguments

- option:

  Viridis color option: "viridis" (default), "magma", "plasma",
  "inferno", "cividis", "rocket", "mako", "turbo"

- ...:

  Additional arguments passed to scale_color_viridis_d()

## Value

A ggplot2 scale object

## Examples

``` r
if (FALSE) { # \dontrun{
library(ggplot2)
ggplot(data, aes(x, y, color = cluster)) + 
  geom_point() + 
  scale_color_mixsynergy()
} # }
```
