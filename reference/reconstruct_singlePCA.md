# Reconstruct Data Using Single PCA Model

Internal helper to reconstruct data matrix using PCA parameters.

## Usage

``` r
reconstruct_singlePCA(X, pca_res)
```

## Arguments

- X:

  Numeric matrix (T x M) of data for one subject.

- pca_res:

  PCA result containing P (loadings) and mu (mean).

## Value

A matrix of reconstructed data (T x M).
