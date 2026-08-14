# Compute SSE for a MixturePCA model

Compute SSE for a MixturePCA model

## Usage

``` r
calc_reconstruction_error_mixturePCA(list_of_data, mpca_fit)
```

## Arguments

- list_of_data:

  The data list.

- mpca_fit:

  The mixture PCA result, containing `$z` and each cluster's `P, mu`.

## Value

SSE (sum of squared errors).
