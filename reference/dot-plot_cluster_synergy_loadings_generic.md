# Generic Internal Helper for Plotting Cluster Synergy Loadings

Internal function that provides shared logic for both MFA and MPCA
synergy loading plots.

## Usage

``` r
.plot_cluster_synergy_loadings_generic(
  loading_list,
  model_type = c("MFA", "MPCA"),
  cluster_ids = NULL,
  plot_type = c("heatmap", "bar"),
  variable_names = NULL,
  variable_label = "Muscle"
)
```

## Arguments

- loading_list:

  A list of loading matrices (M x r each)

- model_type:

  Character, either "MFA" or "MPCA"

- cluster_ids:

  A numeric vector of cluster IDs to plot

- plot_type:

  One of "heatmap" or "bar"

- variable_names:

  Optional character vector of variable/muscle names

- variable_label:

  Label for the variable axis (e.g., "Muscle" or "Variable")

## Value

A ggplot object
