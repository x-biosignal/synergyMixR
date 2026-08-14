# Extract Selection Summary as Data Frame

Converts the summary from
[`select_K_r`](https://x-biosignal.github.io/synergyMixR/reference/select_K_r.md)
to a flat data frame, useful for saving and plotting.

## Usage

``` r
extract_selection_summary(select_result)
```

## Arguments

- select_result:

  Result from
  [`select_K_r`](https://x-biosignal.github.io/synergyMixR/reference/select_K_r.md).

## Value

A data frame with columns K, r, logLik, BIC, and optionally stage (for
twostage strategy).
