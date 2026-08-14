# Compute Factor Scores for Single FA Model

Internal helper to compute factor scores for a single cluster's FA
parameters.

## Usage

``` r
compute_factor_scores_singleFA(X, mu, Lambda, diagPsi)
```

## Arguments

- X:

  Numeric matrix (T x M) of data for one subject.

- mu:

  Mean vector (length M) for the cluster.

- Lambda:

  Loading matrix (M x r) for the cluster.

- diagPsi:

  Diagonal of noise covariance (length M).

## Value

A matrix of factor scores (T x r).
