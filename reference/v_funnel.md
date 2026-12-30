# Create a Funnel Chart

Create a Funnel Chart

## Usage

``` r
v_funnel(
  vc,
  mapping = NULL,
  data = NULL,
  shape = c("trapezoid", "rect"),
  transform = FALSE,
  label = list(visible = TRUE),
  outer_label = list(visible = TRUE),
  orient = c("top", "bottom", "left", "right"),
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

- shape:

  Shape of the funnel's elements: `"trapezoid"` or `"rect"`.

- transform:

  Display conversion between two consecutive levels (ratio between
  values).

- label:

  Labels' options for values displayed inside the funnel, see [online
  documentation](https://www.visactor.io/vchart/option/funnelChart#label).

- outer_label:

  Labels' options for categories displayed outside the funnel, see
  [online
  documentation](https://www.visactor.io/vchart/option/funnelChart#outerLabel).

- orient:

  Orientation of the funnel: `"top"` (default, largest level at the
  top), `"bottom"`, `"left"` or `"right"`.

- ...:

  Additional parameters for the funnel chart, see [online
  documentation](https://www.visactor.io/vchart/option/funnelChart).

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Details

This function creates a dedicated funnel chart, it can't be combined
with other layers.

## Examples

``` r
library(vchartr)

conversion <- data.frame(
  step = c("Visits", "Product page", "Add to cart", "Checkout", "Purchase"),
  users = c(12000, 7400, 3100, 1800, 1250)
)

# Funnel Chart
vchart(conversion) %>%
  v_funnel(aes(step, users))

{"x":{"specs":{"type":"funnel","data":[{"id":"data_1ef12bbb852f","values":{"__vchartr_columns__":{"x":["Visits","Product page","Add to cart","Checkout","Purchase"],"y":[12000,7400,3100,1800,1250]}}}],"id":"serie_1ef110134a84","dataId":"data_1ef12bbb852f","categoryField":"x","valueField":"y","seriesField":"x","shape":"trapezoid","isTransform":false,"funnelOrient":"top","label":{"smartInvert":true,"style":{"lineWidth":0,"text":"datum => datum.y"},"visible":true},"outerLabel":{"position":"left","style":{"text":"datum => datum.x"},"visible":true},"transformLabel":null,"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":false}]},"lazy":false,"default_palette":true},"evals":["specs.label.style.text","specs.outerLabel.style.text"],"jsHooks":[]}
# With conversion rates between levels
vchart(conversion) %>%
  v_funnel(aes(step, users), transform = TRUE)

{"x":{"specs":{"type":"funnel","data":[{"id":"data_1ef12b0f68a0","values":{"__vchartr_columns__":{"x":["Visits","Product page","Add to cart","Checkout","Purchase"],"y":[12000,7400,3100,1800,1250]}}}],"id":"serie_1ef15a4fb994","dataId":"data_1ef12b0f68a0","categoryField":"x","valueField":"y","seriesField":"x","shape":"trapezoid","isTransform":true,"funnelOrient":"top","label":{"smartInvert":true,"style":{"lineWidth":0,"text":"datum => datum.y"},"visible":true},"outerLabel":{"position":"left","style":{"text":"datum => datum.x"},"visible":true},"transformLabel":{"visible":true},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":false}]},"lazy":false,"default_palette":true},"evals":["specs.label.style.text","specs.outerLabel.style.text"],"jsHooks":[]}
# Rectangles, horizontal
vchart(conversion) %>%
  v_funnel(aes(step, users), shape = "rect", orient = "left")

{"x":{"specs":{"type":"funnel","data":[{"id":"data_1ef11b529103","values":{"__vchartr_columns__":{"x":["Visits","Product page","Add to cart","Checkout","Purchase"],"y":[12000,7400,3100,1800,1250]}}}],"id":"serie_1ef12d6f3a86","dataId":"data_1ef11b529103","categoryField":"x","valueField":"y","seriesField":"x","shape":"rect","isTransform":false,"funnelOrient":"left","label":{"smartInvert":true,"style":{"lineWidth":0,"text":"datum => datum.y"},"visible":true},"outerLabel":{"position":"top","style":{"text":"datum => datum.x"},"visible":true},"transformLabel":null,"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":false}]},"lazy":false,"default_palette":true},"evals":["specs.label.style.text","specs.outerLabel.style.text"],"jsHooks":[]}
```
