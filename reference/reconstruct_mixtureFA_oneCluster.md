# Reconstruct Data for One Cluster in MixtureFA Model

Internal helper to reconstruct data for a single subject using one
cluster's MFA parameters.

## Usage

``` r
reconstruct_mixtureFA_oneCluster(X, k, mfa_fit)
```

## Arguments

- X:

  Numeric matrix (T x M) of data for one subject.

- k:

  Cluster index.

- mfa_fit:

  MFA model fit containing cluster parameters.

## Value

A matrix of reconstructed data (T x M).
