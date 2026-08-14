# Select Optimal r Using Subject-Level Cross-Validation

Internal function that implements subject-level k-fold cross-validation
for global FA or PPCA models.

## Usage

``` r
select_r_by_cv(list_of_data, rvec, model, folds, cv_metric, verbose)
```

## Arguments

- list_of_data:

  A list of N matrices, each (T_i x M).

- rvec:

  Vector of candidate r values.

- model:

  Model type: "PPCA" or "FA".

- folds:

  Number of CV folds.

- cv_metric:

  Metric for evaluation: "negLogLik" or "frobenius".

- verbose:

  Logical for diagnostic output.

## Value

A list with r_global, summary, cv_curve, vaf_curve, diagnostics.
