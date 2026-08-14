# Compute SSE for a MixtureFA model

Uses the final hard assignments `mfa_fit$z`, reconstruct each subject's
data.

## Usage

``` r
calc_reconstruction_error_mixtureFA(list_of_data, mfa_fit)
```

## Arguments

- list_of_data:

  The data list.

- mfa_fit:

  The mixture FA result, which contains `$z`, `$Lambda[[k]]`,
  `$mu[[k]]`, `$Psi[[k]]`.

## Value

SSE (sum of squared errors).
