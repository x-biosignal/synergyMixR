# Theme for Parameter Sweep Plots

A consistent theme for parameter sweep visualization that ensures
readable text, clear facets, and prevents layout collapse.

## Usage

``` r
theme_sweep(base_size = 12, base_family = "")
```

## Arguments

- base_size:

  Base font size. Default is 12.

- base_family:

  Base font family. Default is "".

## Value

A ggplot2 theme object

## Examples

``` r
if (FALSE) { # \dontrun{
library(ggplot2)
ggplot(mtcars, aes(wt, mpg)) +
  geom_point() +
  theme_sweep()
} # }
```
