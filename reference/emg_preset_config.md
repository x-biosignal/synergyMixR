# EMG Preprocessing Preset Configurations

Returns preset configurations for common EMG preprocessing scenarios.

## Usage

``` r
emg_preset_config(preset = "default")
```

## Arguments

- preset:

  Preset name:

  - `"default"`: General-purpose EMG preprocessing

  - `"gait"`: Optimized for gait/walking analysis

  - `"isometric"`: Optimized for isometric contractions

  - `"fine_motor"`: Optimized for fine motor tasks

## Value

A list containing preprocessing configuration for each step.

## Examples

``` r
# Get default configuration
config <- emg_preset_config("default")

# Modify for custom needs
config$notch$freq <- 60  # Change to 60 Hz
config$envelope$cutoff <- 10  # Higher cutoff for faster movements
```
