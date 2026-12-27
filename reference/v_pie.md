# Create a Pie Chart

Create a Pie Chart

## Usage

``` r
v_pie(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  label = list(visible = TRUE),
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

- label:

  Options for displaying labels on the pie chart.

- ...:

  Additional parameters for the serie.

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

# Basic Pie Chart
subset(world_electricity, year == 2023 & type == "total") %>%
  vchart() %>% 
  v_pie(aes(x = source, y = generation))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c146dcfaa7","values":{"__vchartr_columns__":{"x":["Low carbon","Fossil fuels"],"y":[11599.64,17879.41]}}}],"series":[{"type":"pie","id":"serie_20c17fae372a","dataId":"data_20c146dcfaa7","seriesField":"x","valueField":"y","label":{"visible":true}}]},"lazy":false},"evals":[],"jsHooks":[]}
# Use custom colors
subset(world_electricity, year == 2023 & type == "total") %>%
  vchart() %>% 
  v_pie(aes(x = source, y = generation)) %>%
  v_scale_color_manual(c(
    "Low carbon" = "#a3be8c",
    "Fossil fuels" = "#4C566A"
  ))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c1b90206","values":{"__vchartr_columns__":{"x":["Low carbon","Fossil fuels"],"y":[11599.64,17879.41]}}}],"series":[{"type":"pie","id":"serie_20c165bb192a","dataId":"data_20c1b90206","seriesField":"x","valueField":"y","label":{"visible":true}}],"color":{"specified":{"Low carbon":"#a3be8c","Fossil fuels":"#4C566A"}}},"lazy":false},"evals":[],"jsHooks":[]}
# Customize tooltip
subset(world_electricity, year == 2023 & type == "total") %>%
  vchart() %>% 
  v_pie(aes(x = source, y = generation)) %>%
  v_specs_tooltip(
    mark = list(
      content = list(
        list(
          key = JS("datum => datum['x']"),
          value = JS("datum => Math.round(datum['y']) + ' TWh'")
        ),
        list(
          hasShape = FALSE,
          key = "Proportion",
          value = JS("datum => datum._percent_ + '%'")
        )
      )
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_20c164a58548","values":{"__vchartr_columns__":{"x":["Low carbon","Fossil fuels"],"y":[11599.64,17879.41]}}}],"series":[{"type":"pie","id":"serie_20c1443986fd","dataId":"data_20c164a58548","seriesField":"x","valueField":"y","label":{"visible":true}}],"tooltip":{"mark":{"content":[{"key":"datum => datum['x']","value":"datum => Math.round(datum['y']) + ' TWh'"},{"hasShape":false,"key":"Proportion","value":"datum => datum._percent_ + '%'"}]}}},"lazy":false},"evals":["specs.tooltip.mark.content.0.key","specs.tooltip.mark.content.0.value","specs.tooltip.mark.content.1.value"],"jsHooks":[]}

# Nested Pie Chart
vchart() %>% 
  v_pie(
    data = subset(world_electricity, year == 2023 & type == "total"),
    mapping = aes(x = source, y = generation),
    outerRadius = 0.65,
    innerRadius = 0,
    label = list(
      visible = TRUE,
      position = "inside",
      rotate = FALSE,
      style = list(fill = "white")
    ),
    pie = list(
      style = list(
        stroke = "#FFFFFF",
        lineWidth = 2
      )
    )
  ) %>% 
  v_pie(
    data = subset(world_electricity, year == 2023 & type == "detail"),
    mapping = aes(x = source, y = generation),
    outerRadius = 0.8,
    innerRadius = 0.67,
    pie = list(
      style = list(
        stroke = "#FFFFFF",
        lineWidth = 2
      )
    )
  ) 

{"x":{"specs":{"type":"common","data":[{"id":"data_20c1670a4f2e","values":{"__vchartr_columns__":{"x":["Low carbon","Fossil fuels"],"y":[11599.64,17879.41]}}},{"id":"data_20c1323c78b8","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[8913.9,2685.74,788.55,6622.93,10467.93]}}}],"series":[{"type":"pie","id":"serie_20c1655369e2","dataId":"data_20c1670a4f2e","seriesField":"x","valueField":"y","label":{"visible":true,"position":"inside","rotate":false,"style":{"fill":"white"}},"outerRadius":0.65,"innerRadius":0,"pie":{"style":{"stroke":"#FFFFFF","lineWidth":2}}},{"type":"pie","id":"serie_20c11312259b","dataId":"data_20c1323c78b8","seriesField":"x","valueField":"y","label":{"visible":true},"outerRadius":0.8,"innerRadius":0.67,"pie":{"style":{"stroke":"#FFFFFF","lineWidth":2}}}]},"lazy":false},"evals":[],"jsHooks":[]}
```
