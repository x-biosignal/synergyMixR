# Align Bootstrap Loadings to Reference Using Procrustes

Internal function that aligns bootstrap loading matrices to reference
loadings using orthogonal Procrustes rotation and handles cluster label
switching.

## Usage

``` r
align_bootstrap_loadings(boot_W, reference_W, boot_z)
```

## Arguments

- boot_W:

  List of K loading matrices from bootstrap sample

- reference_W:

  List of K loading matrices from reference fit

- boot_z:

  Bootstrap cluster assignments (for label switching detection)

## Value

List of K aligned loading matrices
