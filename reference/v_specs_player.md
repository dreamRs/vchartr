# Set player options

Set player options

## Usage

``` r
v_specs_player(vc, ...)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- ...:

  Options for the legend, see examples or [online
  documentation](https://www.visactor.io/vchart/option/commonChart#player).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

world_electricity %>% 
  subset(type == "detail") %>% 
  vchart() %>%
  v_bar(
    aes(source, generation, player = year)
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[5285.56,2498.73,1120.83,5237,9607.299999999999],"player":[2014,2014,2014,2014,2014]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ed7496c57eb","dataId":"data_1ed765e12677","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"player":{"auto":false,"loop":false,"alternate":true,"interval":500,"width":500,"position":"middle","type":"discrete","specs":[{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[5285.56,2498.73,1120.83,5237,9607.299999999999],"player":[2014,2014,2014,2014,2014]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[5519.22,2532.93,1118.41,5553.96,9281.27],"player":[2015,2015,2015,2015,2015]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[5858.55,2571.05,1060.76,5839.46,9332.959999999999],"player":[2016,2016,2016,2016,2016]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[6234.46,2594.23,987.45,5958.21,9628.799999999999],"player":[2017,2017,2017,2017,2017]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[6647.13,2658.7,888.5700000000001,6197,10008.43],"player":[2018,2018,2018,2018,2018]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[7010.63,2754.08,834.83,6369.66,9802.030000000001],"player":[2019,2019,2019,2019,2019]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[7483.8,2648.37,773,6332.21,9417.440000000001],"player":[2020,2020,2020,2020,2020]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[7927.13,2762.24,830.76,6492.94,10156.81],"player":[2021,2021,2021,2021,2021]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[8484.629999999999,2639.68,849.26,6581.64,10288.29],"player":[2022,2022,2022,2022,2022]}}}},{"data":{"id":"data_1ed765e12677","values":{"__vchartr_columns__":{"x":["Renewables","Nuclear","Oil","Gas","Coal"],"y":[8913.9,2685.74,788.55,6622.93,10467.93],"player":[2023,2023,2023,2023,2023]}}}}]}},"lazy":false},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
```
