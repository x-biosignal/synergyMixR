# Reconstruct Data for One Cluster in MixturePCA Model

Internal helper to reconstruct data for a single subject using one
cluster's MPCA parameters.

## Usage

``` r
reconstruct_mixturePCA_oneCluster(X, k, mpca_fit)
```

## Arguments

- X:

  Numeric matrix (T x M) of data for one subject.

- k:

  Cluster index.

- mpca_fit:

  MPCA model fit containing cluster parameters.

## Value

A matrix of reconstructed data (T x M).
