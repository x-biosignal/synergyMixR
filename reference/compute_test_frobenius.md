# Compute Frobenius Norm of Reconstruction Error on Test Data

Internal helper function to compute Frobenius norm for CV.

## Usage

``` r
compute_test_frobenius(test_data, fit, model)
```

## Arguments

- test_data:

  List of test data matrices.

- fit:

  Fitted model (from fit_single_pca or fit_single_factor_analysis).

- model:

  Model type: "PPCA" or "FA".

## Value

Frobenius norm of reconstruction error (scalar).
