# Create a Static Table of Simulation Conditions (Table 1)

This function returns a small `data.frame` that describes the parameter
ranges used in the simulation (e.g., `K`, `r`, `N`, `M`, `T_each`,
etc.).

## Usage

``` r
make_table1()
```

## Value

A `data.frame` with columns `Parameter` and `Values`.

## Examples

``` r
if (FALSE) { # \dontrun{
table1 <- make_table1()
print(table1)
} # }
```
