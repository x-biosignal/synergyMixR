# Aggregate Cluster-specific r Values

Helper function to aggregate r values across clusters using different
methods.

## Usage

``` r
aggregate_r_values(cluster_r, method)
```

## Arguments

- cluster_r:

  Named numeric vector of r values for each cluster.

- method:

  Aggregation method: "max", "mean", "min", or "majority".

## Value

The aggregated r value (integer).
