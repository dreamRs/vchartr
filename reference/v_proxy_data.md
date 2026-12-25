# Update data of a chart with a proxy

Update data of a chart with a proxy

## Usage

``` r
v_proxy_data(proxy, data, mapping = NULL, data_id = NULL, facets = NULL)
```

## Arguments

- proxy:

  A proxy created with
  [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md).

- data:

  A `data.frame` with the new data.

- mapping:

  Aesthetics to use, as in the layer function used to create the chart
  (e.g.
  [`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md)). If
  `NULL`, `data` must have columns named after the aesthetics (`x`, `y`,
  `fill`, ...).

- data_id:

  ID of the data to update, as set with the `data_id` argument of the
  layer function. If `NULL`, the first data of the chart is updated.

- facets:

  For a chart with facets, variable(s) used in
  [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md),
  wrapped in `vars(...)`. The panels are those of the initial chart: a
  panel without new data is empty, and new data that doesn't match a
  panel is ignored.

## Value

The `proxy` object (invisibly).

## Details

Data is converted in the same way as in layer functions (e.g. dates are
sent as numbers). Statistical layers
([`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md),
[`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md),
[`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md),
...) compute data in R: their data cannot be updated with a proxy,
re-render the chart instead.

## Examples

``` r
if (FALSE) { # \dontrun{
# in server:
observeEvent(input$update, {
  vchartProxy("mychart") %>%
    v_proxy_data(new_data, aes(x = month, y = value), data_id = "sales")
})
} # }
```
