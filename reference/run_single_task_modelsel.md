# Run Single Task for Model Selection Sweep

Internal function to run model selection for a single parameter
combination.

## Usage

``` r
run_single_task_modelsel(
  p,
  K_true,
  r_true,
  methods,
  strategies,
  K_candidates,
  r_candidates,
  mode,
  criterion = "ICL",
  icl_temperature = 2,
  max_iter,
  tol,
  n_init,
  use_kmeans_init,
  verbose
)
```

## Arguments

- p:

  Data frame row with parameter values.

- K_true:

  Integer. True number of clusters.

- r_true:

  Integer. True number of synergies.

- methods:

  Character vector. Methods to evaluate.

- strategies:

  Character vector. Selection strategies.

- K_candidates:

  Integer vector. Candidate K values.

- r_candidates:

  Integer vector. Candidate r values.

- mode:

  Character. Selection mode.

- max_iter:

  Integer. Maximum EM iterations.

- tol:

  Numeric. Convergence tolerance.

- n_init:

  Integer. Number of initializations.

- use_kmeans_init:

  Logical. Use k-means initialization.

- verbose:

  Logical. Print progress.

## Value

Data frame with results for all method x strategy combinations.
