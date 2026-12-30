# Create a Liquid Chart

Display a value between 0 and 1 as a liquid level in a shape.

## Usage

``` r
v_liquid(
  vc,
  mapping = NULL,
  data = NULL,
  shape = "circle",
  label = TRUE,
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

  Aesthetic `y`: the value to display, between 0 and 1.

- data:

  Default dataset to use for chart. If not already a `data.frame`, it
  will be coerced to with `as.data.frame`.

- shape:

  Shape containing the liquid, e.g. `"circle"`, `"rect"`, `"drop"`,
  `"diamond"`, `"triangle"`, `"square"`, `"star"`.

- label:

  Display the value in the center of the chart: `TRUE` (formatted as a
  percentage), `FALSE` or a text.

- ...:

  Additional parameters for the liquid chart, see [online
  documentation](https://www.visactor.io/vchart/option/liquidChart).

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Details

This function creates a dedicated liquid chart, it can't be combined
with other layers.

## Examples

``` r
library(vchartr)

# Liquid Chart
vchart() %>%
  v_liquid(aes(y = 0.65))

{"x":{"specs":{"type":"liquid","data":[{"id":"data_1ef17f0de60","values":{"__vchartr_columns__":{"y":[0.65]}}}],"id":"serie_1ef1abc6481","dataId":"data_1ef17f0de60","valueField":"y","maskShape":"circle","indicatorSmartInvert":true,"indicator":{"visible":true,"trigger":"none","title":{"visible":true,"style":{"text":"65%","fontSize":32,"fontWeight":"bold"}}}},"lazy":false},"evals":[],"jsHooks":[]}
# Other shapes
vchart() %>%
  v_liquid(aes(y = 0.42), shape = "drop")

{"x":{"specs":{"type":"liquid","data":[{"id":"data_1ef13bd958a3","values":{"__vchartr_columns__":{"y":[0.42]}}}],"id":"serie_1ef141f36b5d","dataId":"data_1ef13bd958a3","valueField":"y","maskShape":"drop","indicatorSmartInvert":true,"indicator":{"visible":true,"trigger":"none","title":{"visible":true,"style":{"text":"42%","fontSize":32,"fontWeight":"bold"}}}},"lazy":false},"evals":[],"jsHooks":[]}
vchart() %>%
  v_liquid(aes(y = 0.8), shape = "rect", label = "80% of target")

{"x":{"specs":{"type":"liquid","data":[{"id":"data_1ef16d8374a6","values":{"__vchartr_columns__":{"y":[0.8]}}}],"id":"serie_1ef117ea447d","dataId":"data_1ef16d8374a6","valueField":"y","maskShape":"rect","indicatorSmartInvert":true,"indicator":{"visible":true,"trigger":"none","title":{"visible":true,"style":{"text":"80% of target","fontSize":32,"fontWeight":"bold"}}}},"lazy":false},"evals":[],"jsHooks":[]}
# Custom colors
vchart() %>%
  v_liquid(
    aes(y = 0.3),
    liquid = list(style = list(fill = "#27AE60")),
    liquidOutline = list(style = list(stroke = "#27AE60"))
  )

{"x":{"specs":{"type":"liquid","data":[{"id":"data_1ef13bbaa899","values":{"__vchartr_columns__":{"y":[0.3]}}}],"id":"serie_1ef13531ae3c","dataId":"data_1ef13bbaa899","valueField":"y","maskShape":"circle","indicatorSmartInvert":true,"indicator":{"visible":true,"trigger":"none","title":{"visible":true,"style":{"text":"30%","fontSize":32,"fontWeight":"bold"}}},"liquid":{"style":{"fill":"#27AE60"}},"liquidOutline":{"style":{"stroke":"#27AE60"}}},"lazy":false},"evals":[],"jsHooks":[]}
```
