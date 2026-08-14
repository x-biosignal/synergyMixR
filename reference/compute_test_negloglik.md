# Compute Negative Log-Likelihood on Test Data

Internal helper function to compute negative log-likelihood for CV.

## Usage

``` r
compute_test_negloglik(test_data, fit, model)
```

## Arguments

- test_data:

  List of test data matrices.

- fit:

  Fitted model (from fit_single_pca or fit_single_factor_analysis).

- model:

  Model type: "PPCA" or "FA".

## Value

Negative log-likelihood (scalar).
