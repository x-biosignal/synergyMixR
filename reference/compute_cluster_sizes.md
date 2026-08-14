# Compute Cluster Sizes from a Fitted MFA (or Mixture PCA) Model

Given a result with a vector `z` of length N (the cluster assignments),
this function returns a frequency table, i.e., how many subjects are
assigned to each cluster.

## Usage

``` r
compute_cluster_sizes(res)
```

## Arguments

- res:

  A fitted mixture model object that contains `z`.

## Value

A table of cluster frequencies.

## Examples

``` r
if (FALSE) { # \dontrun{
tab <- compute_cluster_sizes(fit_mfa)
print(tab)
} # }
```
