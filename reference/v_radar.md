# Create a Radar Chart

Create a Radar Chart

## Usage

``` r
v_radar(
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

## Examples

``` r

library(vchartr)

# Default radar chart
subset(electricity_mix, country == "Germany") %>%
  vchart() %>%
  v_radar(aes(source, generation))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c16cefd341","values":{"__vchartr_columns__":{"x":["solar","wind","hydro","nuclear","oil","gas","coal"],"y":[61.56,137.29,19.48,8.75,20.13,76,135.35]}}}],"series":[{"type":"radar","id":"serie_20c16f652bf","dataId":"data_20c16cefd341","categoryField":"x","valueField":"y"}],"axes":[{"orient":"angle"},{"orient":"radius"}]},"lazy":false},"evals":[],"jsHooks":[]}
# Without area
subset(electricity_mix, country == "Germany") %>%
  vchart() %>%
  v_radar(
    aes(source, generation),
    area = list(visible = FALSE)
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_20c127b43e6c","values":{"__vchartr_columns__":{"x":["solar","wind","hydro","nuclear","oil","gas","coal"],"y":[61.56,137.29,19.48,8.75,20.13,76,135.35]}}}],"series":[{"type":"radar","id":"serie_20c13523d937","dataId":"data_20c127b43e6c","categoryField":"x","valueField":"y","area":{"visible":false}}],"axes":[{"orient":"angle"},{"orient":"radius"}]},"lazy":false},"evals":[],"jsHooks":[]}

# Mutliple series
subset(electricity_mix, country %in% c("Germany", "Canada")) %>%
  vchart() %>%
  v_radar(aes(source, generation, color = country))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c14bc6ef7b","values":{"__vchartr_columns__":{"x":["solar","solar","wind","wind","hydro","hydro","nuclear","nuclear","oil","oil","gas","gas","coal","coal"],"y":[7.48,61.56,38.1,137.29,365.39,19.48,88.91,8.75,2.61,20.13,91.16,76,32.33,135.35],"colour":["Canada","Germany","Canada","Germany","Canada","Germany","Canada","Germany","Canada","Germany","Canada","Germany","Canada","Germany"]}}}],"series":[{"type":"radar","id":"serie_20c15b8b8a28","dataId":"data_20c14bc6ef7b","categoryField":"x","valueField":"y","seriesField":"colour"}],"axes":[{"orient":"angle"},{"orient":"radius"}],"legends":[{"visible":true}]},"lazy":false},"evals":[],"jsHooks":[]}


# Custom axes
subset(electricity_mix, country == "Germany") %>%
  vchart() %>%
  v_radar(aes(source, generation)) %>%
  v_scale_y_continuous(min = 0, max = 200)

{"x":{"specs":{"type":"common","data":[{"id":"data_20c111043bb7","values":{"__vchartr_columns__":{"x":["solar","wind","hydro","nuclear","oil","gas","coal"],"y":[61.56,137.29,19.48,8.75,20.13,76,135.35]}}}],"series":[{"type":"radar","id":"serie_20c148206144","dataId":"data_20c111043bb7","categoryField":"x","valueField":"y"}],"axes":[{"orient":"angle"},{"orient":"radius","type":"linear","zero":false,"sampling":false,"nice":true,"softMin":0,"softMax":200,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
subset(electricity_mix, country == "Germany") %>%
  vchart() %>%
  v_radar(aes(source, generation)) %>%
  v_scale_y_continuous(
    grid = list(smooth = FALSE),
    domainLine = list(visible = FALSE)
  ) %>%
  v_scale_x_discrete(
    label = list(space = 20),
    domainLine = list(visible = FALSE)
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_20c169458621","values":{"__vchartr_columns__":{"x":["solar","wind","hydro","nuclear","oil","gas","coal"],"y":[61.56,137.29,19.48,8.75,20.13,76,135.35]}}}],"series":[{"type":"radar","id":"serie_20c148251eea","dataId":"data_20c169458621","categoryField":"x","valueField":"y"}],"axes":[{"orient":"angle","type":"band","label":{"space":20},"domainLine":{"visible":false}},{"orient":"radius","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"},"grid":{"smooth":false},"domainLine":{"visible":false}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
```
