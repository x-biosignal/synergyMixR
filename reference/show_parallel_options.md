# Print Summary of Available Parallelization Options

Displays a summary of available parallelization strategies and their
current availability status.

## Usage

``` r
show_parallel_options()
```

## Value

Invisibly returns a list with availability status.

## Examples

``` r
show_parallel_options()
#> 
#> === Available Parallelization Options ===
#> 
#> Local Execution:
#>   grid (mclapply)      [OK]
#>   sequential           [OK] (always available)
#>   future:multisession  [OK]
#>   future:multicore     [OK] (Unix only)
#> 
#> HPC Execution (requires future.batchtools):
#>   PBS/TORQUE           [OK]
#>   SLURM                [OK]
#>   SGE                  [OK]
#>   LSF                  [OK]
#> 
#> Direct PBS Submission (qsub):
#>   pbs                  [OK] (qsub found)
#> 
```
