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

  Other parameters.

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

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

{"x":{"specs":{"type":"common","data":[{"id":"data_2fc1ae8d","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_f22827ff","dataId":"data_2fc1ae8d","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]}},"evals":[],"jsHooks":[]}
# Change background color
chart %>%
  v_theme(.backgroundColor = "#2F2E2F")

{"x":{"specs":{"type":"common","data":[{"id":"data_2fc1ae8d","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_f22827ff","dataId":"data_2fc1ae8d","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"colorScheme":{"default":{"palette":{"backgroundColor":"#2F2E2F"}}}}}},"evals":[],"jsHooks":[]}
# Change default color palette
chart %>%
  v_theme(
    .colorPalette = palette.colors(n = 8, palette = "Okabe-Ito")[-1]
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_2fc1ae8d","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_f22827ff","dataId":"data_2fc1ae8d","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"colorScheme":{"default":{"dataScheme":[{"scheme":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7"]}]}}}}},"evals":[],"jsHooks":[]}
# Axis grid color
chart %>%
  v_theme(.axisGridColor = "red")

{"x":{"specs":{"type":"common","data":[{"id":"data_2fc1ae8d","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_f22827ff","dataId":"data_2fc1ae8d","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"colorScheme":{"default":{"palette":{"axisGridColor":"red"}}}}}},"evals":[],"jsHooks":[]}# same as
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

{"x":{"specs":{"type":"common","data":[{"id":"data_2fc1ae8d","values":{"__vchartr_columns__":{"x":["Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea","Brazil","Germany","South Korea"],"y":[51.72,61.56,29.37,95.73999999999999,137.29,3.41,431.28,19.48,3.7,14.51,8.75,180.49,10.86,20.13,6.87,38.16,76,169.23,17.19,135.35,202.66],"fill":["solar","solar","solar","wind","wind","wind","hydro","hydro","hydro","nuclear","nuclear","nuclear","oil","oil","oil","gas","gas","gas","coal","coal","coal"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_f22827ff","dataId":"data_2fc1ae8d","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}],"theme":{"component":{"axis":{"grid":{"style":{"stroke":"red"}}}}}}},"evals":[],"jsHooks":[]}# see https://www.unpkg.com/@visactor/vchart-theme@1.11.6/public/light.json
# for all possibilities
```
