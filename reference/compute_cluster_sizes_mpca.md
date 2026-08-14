# Compute Cluster Sizes for Mixture PCA

Like
[`compute_cluster_sizes`](https://x-biosignal.github.io/synergyMixR/reference/compute_cluster_sizes.md),
but for a Mixture PCA model result.

## Usage

``` r
compute_cluster_sizes_mpca(res)
```

## Arguments

- res:

  A fitted mixture PCA model result, containing `$z`.

## Value

A table of frequencies of cluster assignments.
