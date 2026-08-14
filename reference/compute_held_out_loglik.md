# Compute Log-Likelihood on Held-Out Data

Internal function to compute log-likelihood of held-out subjects given a
fitted mixture model.

## Usage

``` r
compute_held_out_loglik(test_data, fit, model_type)
```

## Arguments

- test_data:

  List of data matrices for held-out subjects.

- fit:

  Fitted model object from mfa_em_fit or mpca_em_fit.

- model_type:

  Either "MFA" or "MPCA".

## Value

Total log-likelihood of test data.
