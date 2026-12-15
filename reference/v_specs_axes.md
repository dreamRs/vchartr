# Axes configuration

Axes configuration

## Usage

``` r
v_specs_axes(
  vc,
  position = c("left", "bottom", "right", "top", "angle", "radius"),
  ...,
  remove = FALSE
)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- position:

  Position of the axe on the chart.

- ...:

  Configuration options.

- remove:

  If `TRUE` then axe is removed and other parameters are ignored.

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

# Configure some options for axes
vchart() %>%
  v_line(aes(x = month.name, y = sample(5:25, 12))) %>%
  v_specs_axes(
    position = "left",
    title = list(
      visible = TRUE,
      text = "Y axis title",
      position = "start"
    ),
    label = list(
      formatMethod = JS("val => `${val}°C`")
    ),
    domainLine = list(
      visible = TRUE,
      style = list(stroke = "#000")
    ),
    tick = list(
      visible = TRUE,
      tickStep = 2,
      tickSize = 6,
      style = list(stroke = "#000")
    ),
    grid = list(
      visible = TRUE,
      style = list(lineDash = list(0), stroke = "#6E6E6E", zIndex = 100)
    )
  )%>%
  v_specs_axes(
    position = "bottom",
    title = list(
      visible = TRUE,
      text = "X axis title",
      position = "end"
    ),
    domainLine = list(
      visible = TRUE,
      style = list(stroke = "#000")
    ),
    tick = list(
      visible = TRUE,
      tickStep = 2,
      tickSize = 6,
      style = list(stroke = "#000")
    ),
    grid = list(
      visible = TRUE,
      style = list(lineDash = list(0)),
      alternateColor = c("#F2F2F2", "#FFFFFF"),
      alignWithLabel = TRUE
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_e557966d","values":[{"x":"January","y":11},{"x":"February","y":5},{"x":"March","y":24},{"x":"April","y":12},{"x":"May","y":15},{"x":"June","y":19},{"x":"July","y":7},{"x":"August","y":14},{"x":"September","y":13},{"x":"October","y":20},{"x":"November","y":25},{"x":"December","y":21}]}],"series":[{"type":"line","name":"sample(5:25, 12)","id":"serie_7e2f5d84","dataId":"data_e557966d","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band","title":{"visible":true,"text":"X axis title","position":"end"},"domainLine":{"visible":true,"style":{"stroke":"#000"}},"tick":{"visible":true,"tickStep":2,"tickSize":6,"style":{"stroke":"#000"}},"grid":{"visible":true,"style":{"lineDash":[0]},"alternateColor":["#F2F2F2","#FFFFFF"],"alignWithLabel":true}},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":{"visible":true,"tickStep":2,"tickSize":6,"style":{"stroke":"#000"}},"label":{"formatMethod":"val => `${val}°C`"},"title":{"visible":true,"text":"Y axis title","position":"start"},"domainLine":{"visible":true,"style":{"stroke":"#000"}},"grid":{"visible":true,"style":{"lineDash":[0],"stroke":"#6E6E6E","zIndex":100}}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}}},"data":null,"mapping":null,"type":"line"},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}


# By default vline add an axe on the left
vchart() %>%
  v_line(aes(x = month.name, y = sample(5:25, 12))) %>%
  v_specs_axes(position = "left", remove = TRUE) %>%
  v_specs_axes(position = "right", type = "linear")

{"x":{"specs":{"type":"common","data":[{"id":"data_4813838f","values":[{"x":"January","y":14},{"x":"February","y":6},{"x":"March","y":24},{"x":"April","y":16},{"x":"May","y":9},{"x":"June","y":22},{"x":"July","y":25},{"x":"August","y":7},{"x":"September","y":21},{"x":"October","y":15},{"x":"November","y":20},{"x":"December","y":23}]}],"series":[{"type":"line","name":"sample(5:25, 12)","id":"serie_13c8adaa","dataId":"data_4813838f","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"right","type":"linear"}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}}},"data":null,"mapping":null,"type":"line"},"evals":["specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# Use secondary axes
vchart() %>%
  v_line(aes(x = month.name, y = sample(5:25, 12)), serie_id = "serie_left") %>%
  v_line(aes(x = month.name, y = sample(5:25 * 100, 12)), serie_id = "serie_right") %>%
  v_specs_axes(position = "left", seriesId = "serie_left") %>%
  v_specs_axes(position = "right", type = "linear", seriesId = "serie_right")

{"x":{"specs":{"type":"common","data":[{"id":"data_9e830e38","values":[{"x":"January","y":12},{"x":"February","y":7},{"x":"March","y":14},{"x":"April","y":10},{"x":"May","y":11},{"x":"June","y":15},{"x":"July","y":23},{"x":"August","y":19},{"x":"September","y":24},{"x":"October","y":8},{"x":"November","y":20},{"x":"December","y":5}]},{"id":"data_b236d9dd","values":[{"x":"January","y":700},{"x":"February","y":800},{"x":"March","y":1600},{"x":"April","y":1300},{"x":"May","y":1000},{"x":"June","y":2100},{"x":"July","y":2200},{"x":"August","y":1900},{"x":"September","y":2400},{"x":"October","y":1200},{"x":"November","y":2000},{"x":"December","y":2300}]}],"series":[{"type":"line","name":"sample(5:25, 12)","id":"serie_left","dataId":"data_9e830e38","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}},{"type":"line","name":"sample(5:25 * 100, 12)","id":"serie_right","dataId":"data_b236d9dd","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"},"seriesId":"serie_left"},{"orient":"right","type":"linear","seriesId":"serie_right"}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}}},"data":null,"mapping":null,"type":["line","line"]},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
```
