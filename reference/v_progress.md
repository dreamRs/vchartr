# Create a Progress Chart

Create a Progress Chart

## Usage

``` r
v_progress(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  ...,
  serie_id = NULL,
  data_id = NULL
)
```

## Arguments

- vc:

  A chart initialized with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- mapping:

  Default list of aesthetic mappings to use for chart.

- data:

  Default dataset to use for chart. If not already a `data.frame`, it
  will be coerced to with `as.data.frame`.

- name:

  Name for the serie, only used for single serie (no `color`/`fill`
  aesthetic supplied).

- ...:

  Additional parameters for the serie.

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Details

This function creates a dedicated progress chart, it can't be combined
with other layers.

## Examples

``` r

library(vchartr)

vchart() %>%
  v_progress(aes(0.85, "My progress"))

{"x":{"specs":{"type":"linearProgress","data":[{"id":"data_1ef12c7e9efe","values":{"__vchartr_columns__":{"x":[0.85],"y":["My progress"]}}}],"id":"serie_1ef13654be5e","dataId":"data_1ef12c7e9efe","xField":"x","yField":"y","seriesField":"y","direction":"horizontal"},"lazy":false},"evals":[],"jsHooks":[]}
data.frame(
  x = c(0.4, 0.3, 0.8, 0.6),
  y = paste("Course", 1:4)
) %>%
  vchart() %>%
  v_progress(
    aes(x, y),
    cornerRadius = 20,
    bandWidth = 30
  ) %>%
  v_scale_y_discrete(
    label = list(visible = TRUE),
    domainLine = list(visible = FALSE)
  )

{"x":{"specs":{"type":"linearProgress","data":[{"id":"data_1ef1784829bb","values":{"__vchartr_columns__":{"x":[0.4,0.3,0.8,0.6],"y":["Course 1","Course 2","Course 3","Course 4"]}}}],"id":"serie_1ef131fa53fe","dataId":"data_1ef1784829bb","xField":"x","yField":"y","seriesField":"y","direction":"horizontal","cornerRadius":20,"bandWidth":30,"axes":[{"orient":"left","type":"band","label":{"visible":true},"domainLine":{"visible":false}}]},"lazy":false},"evals":[],"jsHooks":[]}
```
