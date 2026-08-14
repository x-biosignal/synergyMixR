# Execute Code with Controlled Internal Threading

This helper function sets environment variables to control the number of
threads used by BLAS/LAPACK and OpenMP operations, executes the provided
expression, and then restores the original environment variables.

## Usage

``` r
with_internal_threads(threads = 1, expr)
```

## Arguments

- threads:

  Integer number of threads to use (default: 1). Must be at least 1.

- expr:

  Expression to evaluate with controlled threading.

## Value

The result of evaluating `expr`.

## Details

This function sets the following environment variables to control
threading:

- `OMP_NUM_THREADS` - OpenMP thread count

- `OPENBLAS_NUM_THREADS` - OpenBLAS thread count

- `MKL_NUM_THREADS` - Intel MKL thread count

- `BLIS_NUM_THREADS` - BLIS thread count

- `OMP_DYNAMIC` - Disable dynamic thread adjustment

- `MKL_DYNAMIC` - Disable MKL dynamic thread adjustment

The original values are restored via
[`on.exit()`](https://rdrr.io/r/base/on.exit.html), ensuring cleanup
even if `expr` throws an error.

This is particularly useful when using
[`parallel::mclapply()`](https://rdrr.io/r/parallel/mclapply.html) or
similar parallelization at a higher level, to prevent CPU
oversubscription from nested parallelism.
