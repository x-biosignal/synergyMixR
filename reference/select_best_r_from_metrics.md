# Select Best r from Metrics Data Frame

Helper function to select the best r value from a data frame of metrics
using normalized scoring with proper weighting.

## Usage

``` r
select_best_r_from_metrics(
  df_metrics,
  criteria,
  vaf_threshold = NULL,
  lambda_smooth = 0.001,
  weights = c(VAF = 0.4, VSS = 0.4, smoothness = 0.2),
  vss_normalize = "logr",
  w_elbow = 0,
  w_r = 0,
  verbose = FALSE
)
```

## Arguments

- df_metrics:

  Data frame with columns r, VAF, VSS, smoothness.

- criteria:

  Character vector of criteria to use.

- vaf_threshold:

  Minimum VAF threshold (optional, NULL to disable).

- lambda_smooth:

  Smoothness penalty weight (deprecated, use weights instead).

- weights:

  Named vector of weights for each criterion. Default: c(VAF=0.4,
  VSS=0.4, smoothness=0.2).

- vss_normalize:

  Method for normalizing VSS: "logr" (divide by log(r)), "max" (divide
  by max), "r" (divide by r), "r2" (divide by r^2), or "none". Default:
  "logr".

- w_elbow:

  Weight for DeltaVAF (elbow detection). Default: 0 (disabled).

- w_r:

  Weight for direct r penalty. Default: 0 (disabled).

- verbose:

  Logical. If TRUE, print diagnostic information. Default: FALSE.

## Value

The selected r value.
