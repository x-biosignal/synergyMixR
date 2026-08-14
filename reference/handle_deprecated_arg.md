# Handle Deprecated Arguments

Checks for deprecated argument names in \`...\` and returns the value
with a deprecation warning if found.

## Usage

``` r
handle_deprecated_arg(
  dots,
  old_name,
  new_name,
  new_value,
  pkg_name = "synergyMixR"
)
```

## Arguments

- dots:

  Named list from \`list(...)\`

- old_name:

  Character. The deprecated argument name

- new_name:

  Character. The new argument name

- new_value:

  Current value of the new argument

- pkg_name:

  Package name for the warning message

## Value

The value to use (from new_name if set, otherwise from old_name)

## Examples

``` r
if (FALSE) { # \dontrun{
my_func <- function(new_arg = 5, ...) {
  dots <- list(...)
  new_arg <- handle_deprecated_arg(dots, "old_arg", "new_arg", new_arg)
  # ... use new_arg
}
} # }
```
