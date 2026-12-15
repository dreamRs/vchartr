# Large datasets

``` r

library(vchartr)
```

{vchartr} can display time series with hundreds of thousands of points.
A few mechanisms keep charts fast:

- Only the variables used in the chart are sent to the browser, by
  columns, which keeps the data size small.
- Lines and areas are sampled in the browser when data has more than 10
  000 rows.
- Axes ticks on dates are computed on the range displayed.

## Sampling

With more than 10 000 rows,
[`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md) and
[`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md) use
the
[Largest-Triangle-Three-Buckets](https://skemman.is/bitstream/1946/15343/3/SS_MSthesis.pdf)
algorithm: the shape of the curve is kept while only a few points per
pixel are drawn. Sampling is done again when zooming, so details appear:

``` r

set.seed(42)
n <- 50000
dat <- data.frame(
  time = as.POSIXct("2024-01-01", tz = "UTC") + 60 * seq_len(n),
  value = cumsum(rnorm(n))
)

vchart(dat) %>%
  v_line(aes(time, value)) %>%
  v_specs_datazoom()
```

Other sampling methods are available with the `sampling` option:
`"min"`, `"max"`, `"sum"` and `"average"`. Disable sampling with
`sampling = NULL`:

``` r

# Use maximum values
vchart(dat) %>%
  v_line(aes(time, value), sampling = "max")

# Disable sampling
vchart(dat) %>%
  v_line(aes(time, value), sampling = NULL)
```

Change the number of rows from which sampling is used with an option:

``` r

options(vchartr.sampling.threshold = 50000)
```

## Tips

- Only keep the variables needed: aesthetics are evaluated before data
  is sent, so unused columns are not included, but aggregating data in R
  (for example by hour instead of by minute) is always more efficient.
- Disable animations on large charts with `v_specs(animation = FALSE)`.
- Avoid displaying points on lines (`point = list(visible = FALSE)`, the
  default).
- Use
  [`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md)
  to let users explore details.
