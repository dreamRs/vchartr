# Theme for Charts

Theme for Charts

## Usage

``` r
v_theme(
  vc,
  .colorPalette = NULL,
  .backgroundColor = NULL,
  .borderColor = NULL,
  .shadowColor = NULL,
  .hoverBackgroundColor = NULL,
  .sliderRailColor = NULL,
  .sliderHandleColor = NULL,
  .sliderTrackColor = NULL,
  .popupBackgroundColor = NULL,
  .primaryFontColor = NULL,
  .secondaryFontColor = NULL,
  .tertiaryFontColor = NULL,
  .axisLabelFontColor = NULL,
  .disableFontColor = NULL,
  .axisMarkerFontColor = NULL,
  .axisGridColor = NULL,
  .axisDomainColor = NULL,
  .dataZoomHandleStrokeColor = NULL,
  .dataZoomChartColor = NULL,
  .playerControllerColor = NULL,
  .scrollBarSliderColor = NULL,
  .axisMarkerBackgroundColor = NULL,
  .markLabelBackgroundColor = NULL,
  .markLineStrokeColor = NULL,
  .dangerColor = NULL,
  .warningColor = NULL,
  .successColor = NULL,
  .infoColor = NULL,
  .discreteLegendPagerTextColor = NULL,
  .discreteLegendPagerHandlerColor = NULL,
  .discreteLegendPagerHandlerDisableColor = NULL,
  ...
)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- .colorPalette:

  Vector of colors to use as default.

- .backgroundColor:

  background Color

- .borderColor:

  border Color

- .shadowColor:

  shadow Color

- .hoverBackgroundColor:

  hoverBackground Color

- .sliderRailColor:

  slider Rail Color

- .sliderHandleColor:

  slider Handle Color

- .sliderTrackColor:

  slider Track Color

- .popupBackgroundColor:

  popup Background Color

- .primaryFontColor:

  primary Font Color

- .secondaryFontColor:

  secondary Font Color

- .tertiaryFontColor:

  tertiary Font Color

- .axisLabelFontColor:

  axisLabel Font Color

- .disableFontColor:

  disable Font Color

- .axisMarkerFontColor:

  axis Marker Font Color

- .axisGridColor:

  axis Grid Color

- .axisDomainColor:

  axis Domain Color

- .dataZoomHandleStrokeColor:

  data Zoom Handle Stroke Color

- .dataZoomChartColor:

  data Zoom Chart Color

- .playerControllerColor:

  player Controller Color

- .scrollBarSliderColor:

  scroll Bar Slider Color

- .axisMarkerBackgroundColor:

  axis Marker Background Color

- .markLabelBackgroundColor:

  mark Label Background Color

- .markLineStrokeColor:

  mark Line Stroke Color

- .dangerColor:

  danger Color

- .warningColor:

  warning Color

- .successColor:

  success Color

- .infoColor:

  info Color

- .discreteLegendPagerTextColor:

  discrete Legend Pager Text Color

- .discreteLegendPagerHandlerColor:

  discrete Legend Pager Handler Color

- .discreteLegendPagerHandlerDisableColor:

  discrete Legend Pager Handler Disable Color

- ...:

  Other theme options, e.g. `fontFamily`, `token` (font sizes),
  `background`, `padding`, `component` (axes, legend, tooltip, title,
  ...) or `markByName` (style of bars, lines, points, ...). See
  `vignette("themes")` online article and [VChart theme
  documentation](https://www.visactor.io/vchart/guide/tutorial_docs/Theme/Theme_Config_Rule).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Global theme

To apply a theme to all charts (for example in a report or a Shiny
application), use option `vchartr.theme`, either with a function
applying a theme to a chart, or with a list of arguments for
`v_theme()`:

    my_theme <- function(vc) {
      v_theme(vc, .backgroundColor = "#FAF7F0", fontFamily = "Georgia, serif")
    }
    options(vchartr.theme = my_theme)

    # or
    options(vchartr.theme = list(.backgroundColor = "#FAF7F0", fontFamily = "Georgia, serif"))

The global theme is applied when the chart is rendered. Options set with
`v_theme()` on a chart take precedence over the global theme. Only the
theme is used from the function, other options it may set on the chart
are ignored. Use `options(vchartr.theme = NULL)` to remove the global
theme.

## Examples

``` r

library(vchartr)

chart <- subset(
  electricity_mix,
  country %in% c("Germany", "Brazil", "South Korea")
) %>%
  vchart() %>%
  v_bar(aes(country, generation, fill = source))

# Default appearance
chart

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Change background color
chart %>%
  v_theme(.backgroundColor = "#2F2E2F")

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"colorScheme":{"default":{"palette":{"backgroundColor":"#2F2E2F"}}}}},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Change default color palette
chart %>%
  v_theme(
    .colorPalette = palette.colors(n = 8, palette = "Okabe-Ito")[-1]
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"legends":[{"visible":true}],"theme":{"colorScheme":{"default":{"dataScheme":[{"scheme":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7"]}]}}}},"lazy":false,"default_palette":true,"default_color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"]},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Axis grid color
chart %>%
  v_theme(.axisGridColor = "red")

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"colorScheme":{"default":{"palette":{"axisGridColor":"red"}}}}},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}# same as
chart %>%
  v_theme(
    component = list(
      axis = list(
        grid = list(
          style = list(
            # lineWidth = 3, # but more options available
            stroke = "red"
          )
        )
      )
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"component":{"axis":{"grid":{"style":{"stroke":"red"}}}}}},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}# see https://www.unpkg.com/@visactor/vchart-theme@1.11.6/public/light.json
# for all possibilities


# Change fonts
chart %>%
  v_theme(
    fontFamily = "Georgia, serif",
    token = list(l5FontSize = 13)
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"fontFamily":"Georgia, serif","token":{"l5FontSize":13}}},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Style axes, legend and tooltip
chart %>%
  v_theme(
    component = list(
      axis = list(
        domainLine = list(visible = FALSE),
        grid = list(style = list(lineDash = list(2, 2)))
      ),
      discreteLegend = list(
        orient = "top",
        item = list(shape = list(style = list(symbolType = "circle")))
      ),
      tooltip = list(
        panel = list(backgroundColor = "#2E3440"),
        titleLabel = list(fontColor = "#ECEFF4"),
        keyLabel = list(fontColor = "#D8DEE9"),
        valueLabel = list(fontColor = "#EBCB8B")
      )
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"component":{"axis":{"domainLine":{"visible":false},"grid":{"style":{"lineDash":[2,2]}}},"discreteLegend":{"orient":"top","item":{"shape":{"style":{"symbolType":"circle"}}}},"tooltip":{"panel":{"backgroundColor":"#2E3440"},"titleLabel":{"fontColor":"#ECEFF4"},"keyLabel":{"fontColor":"#D8DEE9"},"valueLabel":{"fontColor":"#EBCB8B"}}}}},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Style of bars
chart %>%
  v_theme(
    markByName = list(
      bar = list(style = list(cornerRadius = 5))
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"markByName":{"bar":{"style":{"cornerRadius":5}}}}},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Create a reusable theme
my_theme <- function(vc) {
  v_theme(
    vc,
    .colorPalette = c("#264653", "#2A9D8F", "#8AB17D", "#E9C46A", "#F4A261", "#E76F51", "#9C6644"),
    .backgroundColor = "#FAF7F0",
    fontFamily = "Georgia, serif"
  )
}
chart %>% my_theme()

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed77d077dfa","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed77eb0d7fe","dataId":"data_1ed77d077dfa","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"legends":[{"visible":true}],"theme":{"fontFamily":"Georgia, serif","colorScheme":{"default":{"palette":{"backgroundColor":"#FAF7F0"},"dataScheme":[{"scheme":["#264653","#2A9D8F","#8AB17D","#E9C46A","#F4A261","#E76F51","#9C6644"]}]}}}},"lazy":false,"default_palette":true,"default_color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"]},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
```
