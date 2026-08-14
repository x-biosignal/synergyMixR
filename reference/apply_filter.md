# Apply Filter to EMG Data

Internal function to apply a filter to various data structures.

## Usage

``` r
apply_filter(data, bf, zero_phase)
```

## Arguments

- data:

  EMG data (vector, matrix, or list)

- bf:

  Filter object from signal package

- zero_phase:

  Whether to use zero-phase filtering

## Value

Filtered data
