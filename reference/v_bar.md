# Create a Bar Chart

Create a Bar Chart

## Usage

``` r
v_bar(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  stack = FALSE,
  percent = FALSE,
  direction = c("vertical", "horizontal"),
  ...,
  serie_id = NULL,
  data_id = NULL,
  data_specs = list()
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

- stack:

  Whether to stack the data or not (if `fill` aesthetic is provided).

- percent:

  Whether to display the data as a percentage.

- direction:

  The direction configuration of the chart: `"vertical"` (default) or
  `"horizontal"`.

- ...:

  Additional parameters for the serie.

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

- data_specs:

  Additional options for the data, see [online
  documentation](https://visactor.io/vchart/option/commonChart#data(IDataType%7CIDataType%5B%5D).IDataValues).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Details

With aesthetics `ymin` and `ymax` (instead of `y`), bars are drawn
between two values (range column chart). Use dates for `ymin` and `ymax`
with `direction = "horizontal"` to create a Gantt chart.

## Examples

``` r

library(vchartr)

# Classic Bar Chart
vchart(top_generation) %>% 
  v_bar(aes(country, electricity_generation))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef176af7fd2","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ef15ad96864","dataId":"data_1ef176af7fd2","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Horizontal Bar Chart
vchart(top_generation) %>% 
  v_bar(aes(country, electricity_generation), direction = "horizontal")

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef15ca96445","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"bottom","type":"linear"},{"orient":"left","type":"band"}],"series":[{"type":"bar","id":"serie_1ef133139cae","dataId":"data_1ef15ca96445","stack":false,"percent":false,"direction":"horizontal","xField":"y","yField":"x","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Grouped Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef110886483","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[7784.29,8052.15,8429.6,8828.690000000001,9305.83,9764.709999999999,10132.17,10689.37,11124.31,11599.64,15965.13,15953.64,16233.18,16574.461,17094,17006.52,16522.65,17480.51,17719.189,17879.41],"fill":["Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ef14d3d8b69","dataId":"data_1ef110886483","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Horizontal Grouped Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source), direction = "horizontal")

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef146481923","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[7784.29,8052.15,8429.6,8828.690000000001,9305.83,9764.709999999999,10132.17,10689.37,11124.31,11599.64,15965.13,15953.64,16233.18,16574.461,17094,17006.52,16522.65,17480.51,17719.189,17879.41],"fill":["Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels"]}}}],"axes":[{"orient":"bottom","type":"linear"},{"orient":"left","type":"band"}],"series":[{"type":"bar","id":"serie_1ef141466147","dataId":"data_1ef146481923","seriesField":"fill","stack":false,"percent":false,"direction":"horizontal","xField":"y","yField":["x","fill"],"name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Stacked Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source), stack = TRUE)

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef15300698f","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[7784.29,8052.15,8429.6,8828.690000000001,9305.83,9764.709999999999,10132.17,10689.37,11124.31,11599.64,15965.13,15953.64,16233.18,16574.461,17094,17006.52,16522.65,17480.51,17719.189,17879.41],"fill":["Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ef1424e5d10","dataId":"data_1ef15300698f","seriesField":"fill","stack":true,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Percentage Stacked Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source), stack = TRUE, percent = TRUE)

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef1649ffb16","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[7784.29,8052.15,8429.6,8828.690000000001,9305.83,9764.709999999999,10132.17,10689.37,11124.31,11599.64,15965.13,15953.64,16233.18,16574.461,17094,17006.52,16522.65,17480.51,17719.189,17879.41],"fill":["Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_1ef14b0122ff","dataId":"data_1ef1649ffb16","seriesField":"fill","stack":true,"percent":true,"direction":"vertical","xField":"x","yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}

# Range Bar Chart: bars between two values
vchart(meteo_paris) %>%
  v_bar(aes(month, ymin = temperature_min, ymax = temperature_max))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef1612350a7","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"ymin":[1.7,1.4,3.2,5.8,9.5,12.8,15,14.6,11.9,9.199999999999999,5.1,2.3],"ymax":[6.9,8.1,11.6,15.2,18.6,22.1,24.2,24,20.9,16.4,10.7,7.5]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"rangeColumn","id":"serie_1ef162fe6ff8","dataId":"data_1ef1612350a7","name":"temperature_min/temperature_max","direction":"vertical","xField":"x","yField":["ymin","ymax"]}]},"lazy":false},"evals":[],"jsHooks":[]}
# Gantt chart: dates on value axis, horizontal bars
tasks <- data.frame(
  task = c("Specifications", "Development", "Tests", "Documentation", "Release"),
  start = as.Date(c("2025-01-06", "2025-01-27", "2025-03-10", "2025-03-17", "2025-04-07")),
  end = as.Date(c("2025-01-24", "2025-03-14", "2025-04-04", "2025-04-04", "2025-04-11")),
  team = c("Product", "Dev", "QA", "Product", "Dev")
)
vchart(tasks) %>%
  v_bar(
    aes(task, ymin = start, ymax = end, fill = team),
    direction = "horizontal"
  ) %>%
  v_scale_y_discrete(inverse = TRUE)

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef15399730b","values":{"__vchartr_columns__":{"x":["Specifications","Development","Tests","Documentation","Release"],"ymin":[20094,20115,20157,20164,20185],"ymax":[20112,20161,20182,20182,20189],"fill":["Product","Dev","QA","Product","Dev"]}}}],"axes":[{"orient":"bottom","type":"linear","sampling":false,"zero":false,"nice":false,"tick":{"visible":true,"tickMode":"vchartr_time_ticks(\"date\", null)"},"label":{"formatMethod":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()","flush":true,"autoHide":true,"autoHideSeparation":10}},{"orient":"left","type":"band","inverse":true}],"series":[{"type":"rangeColumn","id":"serie_1ef1237252c7","dataId":"data_1ef15399730b","name":"start/end","seriesField":"fill","direction":"horizontal","xField":["ymin","ymax"],"yField":"x"}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fmt = (function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})();\nreturn value => {\nif (value === null || typeof value !== 'object') return fmt(value);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fmt(value.ymin) + ' - ' + fmt(value.ymax);\nif (value.hasOwnProperty('y')) return fmt(value.y);\nreturn value;\n};\n})()"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fmt = (function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})();\nreturn value => {\nif (value === null || typeof value !== 'object') return fmt(value);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fmt(value.ymin) + ' - ' + fmt(value.ymax);\nif (value.hasOwnProperty('y')) return fmt(value.y);\nreturn value;\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.axes.0.tick.tickMode","specs.axes.0.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
```
