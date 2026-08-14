# Get Unified Viridis Color Scale for Continuous Values

Returns a consistent viridis color scale for continuous fill aesthetics.
Uses the "viridis" option by default for colorblind-friendly
visualization.

## Usage

``` r
scale_fill_mixsynergy(option = "viridis", direction = 1, ...)
```

## Arguments

- option:

  Viridis color option: "viridis" (default), "magma", "plasma",
  "inferno", "cividis", "rocket", "mako", "turbo"

- direction:

  Direction of color scale: 1 (default) or -1 (reversed)

- ...:

  Additional arguments passed to scale_fill_viridis_c()

## Value

A ggplot2 scale object

## Examples

``` r
if (FALSE) { # \dontrun{
library(ggplot2)
ggplot(data, aes(x, y, fill = value)) + 
  geom_tile() + 
  scale_fill_mixsynergy()
} # }
```
