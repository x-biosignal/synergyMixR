# Validate Model Type

Validates that model_type is one of the supported types.

## Usage

``` r
validate_model_type(model_type, allowed = c("MFA", "MPCA"))
```

## Arguments

- model_type:

  Character string specifying the model type

- allowed:

  Character vector of allowed model types. Default: c("MFA", "MPCA")

## Value

The validated (and possibly standardized) model_type
