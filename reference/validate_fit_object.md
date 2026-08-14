# Validate Fitted Model Object

Validates that a fitted model object has the expected structure.

## Usage

``` r
validate_fit_object(fit, model_type = NULL, required_fields = NULL)
```

## Arguments

- fit:

  Fitted model object

- model_type:

  Expected model type ("MFA" or "MPCA"). If NULL, auto-detect.

- required_fields:

  Character vector of fields that must be present

## Value

The detected or validated model_type
