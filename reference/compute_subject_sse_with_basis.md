# Helper function to compute SSE for a single subject with a given basis

Helper function to compute SSE for a single subject with a given basis

## Usage

``` r
compute_subject_sse_with_basis(Xi, Wi, mu_i, sd_i)
```

## Arguments

- Xi:

  Data matrix for subject i (T x M)

- Wi:

  Basis matrix (M x r)

- mu_i:

  Mean vector for subject i (length M)

- sd_i:

  Standard deviation vector for subject i (length M)

## Value

SSE value for this subject
