# Create a Rose Chart

Nightingale rose chart: a bar chart in polar coordinates.

## Usage

``` r
v_rose(
  vc,
  mapping = NULL,
  data = NULL,
  stack = TRUE,
  outerRadius = 0.8,
  innerRadius = 0,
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

- stack:

  Whether to stack the data or not (if `fill` aesthetic is provided).

- outerRadius, innerRadius:

  Outer and inner radius of the chart, between 0 and 1.

- ...:

  Additional parameters for the rose chart, see [online
  documentation](https://www.visactor.io/vchart/option/roseChart).

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Details

This function creates a dedicated rose chart, it can't be combined with
other layers.

## Examples

``` r
library(vchartr)

# Rose Chart
vchart(meteo_paris) %>%
  v_rose(aes(month, precipitation))

{"x":{"specs":{"type":"rose","data":[{"id":"data_1ed765365b39","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"y":[57,52,53,56,69,63,60,60,51,65,64,70]}}}],"id":"serie_1ed73758b24b","dataId":"data_1ed765365b39","categoryField":"x","valueField":"y","seriesField":"x","stack":false,"outerRadius":0.8,"innerRadius":0,"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":[],"jsHooks":[]}
# With a hole in the middle
vchart(meteo_paris) %>%
  v_rose(aes(month, sunshine_hours), innerRadius = 0.2)

{"x":{"specs":{"type":"rose","data":[{"id":"data_1ed7160aca05","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"y":[3,4,6,8,9,9,10,9,7,5,3,3]}}}],"id":"serie_1ed769fe914f","dataId":"data_1ed7160aca05","categoryField":"x","valueField":"y","seriesField":"x","stack":false,"outerRadius":0.8,"innerRadius":0.2,"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":[],"jsHooks":[]}
# Stacked
electricity <- subset(world_electricity, type == "detail" & year >= 2010)
vchart(electricity) %>%
  v_rose(aes(year, generation, fill = source))

{"x":{"specs":{"type":"rose","data":[{"id":"data_1ed73617ce1a","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[5285.56,5519.22,5858.55,6234.46,6647.13,7010.63,7483.8,7927.13,8484.629999999999,8913.9,2498.73,2532.93,2571.05,2594.23,2658.7,2754.08,2648.37,2762.24,2639.68,2685.74,1120.83,1118.41,1060.76,987.45,888.5700000000001,834.83,773,830.76,849.26,788.55,5237,5553.96,5839.46,5958.21,6197,6369.66,6332.21,6492.94,6581.64,6622.93,9607.299999999999,9281.27,9332.959999999999,9628.799999999999,10008.43,9802.030000000001,9417.440000000001,10156.81,10288.29,10467.93],"fill":["Renewables","Renewables","Renewables","Renewables","Renewables","Renewables","Renewables","Renewables","Renewables","Renewables","Nuclear","Nuclear","Nuclear","Nuclear","Nuclear","Nuclear","Nuclear","Nuclear","Nuclear","Nuclear","Oil","Oil","Oil","Oil","Oil","Oil","Oil","Oil","Oil","Oil","Gas","Gas","Gas","Gas","Gas","Gas","Gas","Gas","Gas","Gas","Coal","Coal","Coal","Coal","Coal","Coal","Coal","Coal","Coal","Coal"]}}}],"id":"serie_1ed7772565f7","dataId":"data_1ed73617ce1a","categoryField":"x","valueField":"y","seriesField":"fill","stack":true,"outerRadius":0.8,"innerRadius":0,"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":[],"jsHooks":[]}
```
