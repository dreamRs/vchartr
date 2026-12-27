# Axis scale for continuous data

Axis scale for continuous data

## Usage

``` r
v_scale_x_continuous(
  vc,
  name = NULL,
  breaks = NULL,
  pretty = TRUE,
  labels = NULL,
  labels_tooltip = labels,
  zero = NULL,
  min = NULL,
  max = NULL,
  ...,
  position = "bottom"
)

v_scale_y_continuous(
  vc,
  name = NULL,
  breaks = NULL,
  pretty = TRUE,
  labels = NULL,
  labels_tooltip = labels,
  zero = NULL,
  min = NULL,
  max = NULL,
  ...,
  position = "left"
)

v_scale_x_log(
  vc,
  name = NULL,
  breaks = NULL,
  pretty = TRUE,
  labels = NULL,
  labels_tooltip = labels,
  zero = NULL,
  min = NULL,
  max = NULL,
  ...,
  position = "bottom"
)

v_scale_y_log(
  vc,
  name = NULL,
  breaks = NULL,
  pretty = TRUE,
  labels = NULL,
  labels_tooltip = labels,
  zero = NULL,
  min = NULL,
  max = NULL,
  ...,
  position = "left"
)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md) or
  specific chart's type function.

- name:

  Title for the axis.

- breaks:

  One of:

  - A single `numeric` value giving the number of breaks.

  - A numeric vector of positions.

- pretty:

  Use [`pretty()`](https://rdrr.io/r/base/pretty.html) to identify
  breaks if `breaks` is a single numeric value.

- labels, labels_tooltip:

  The format to be applied on numeric in the labels/tooltip. Either:

  - A single character indicating the D3 format.

  - A `JS` function, such as
    [`format_num_d3()`](https://dreamrs.github.io/vchartr/reference/format_num_d3.md).

  By default, values in tooltip are rounded to 2 decimals (3 significant
  digits for values lower than 1).

- zero:

  Force axis to start at 0.

- min:

  Minimum value on the axis.

- max:

  Maximum value on the axis.

- ...:

  Additional parameters for the axis.

- position:

  Position of the axis.

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

# Add a title to the axis
vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(name = "Electricity generation")

{"x":{"specs":{"type":"common","data":[{"id":"data_20c11f93f90d","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"},"title":{"visible":true,"text":"Electricity generation","position":"middle"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c14eee3c65","dataId":"data_20c11f93f90d","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.label.formatMethod","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source)) %>%
  v_scale_y_continuous(name = "Electricity generation")

{"x":{"specs":{"type":"common","data":[{"id":"data_20c128ebfd3d","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[7784.29,8052.15,8429.6,8828.690000000001,9305.83,9764.709999999999,10132.17,10689.37,11124.31,11599.64,15965.13,15953.64,16233.18,16574.461,17094,17006.52,16522.65,17480.51,17719.189,17879.41],"fill":["Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels"]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"},"title":{"visible":true,"text":"Electricity generation","position":"middle"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c1121056d8","dataId":"data_20c128ebfd3d","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.axes.0.label.formatMethod","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Specify number of breaks
vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(breaks = 10)

{"x":{"specs":{"type":"common","data":[{"id":"data_20c168b27827","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":{"visible":true,"tickStep":1,"dataFilter":"(function() {var values = new Set([0, 1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]); return axisData => axisData.filter(x => values.has(x.rawValue));})()"},"label":{"dataFilter":"(function() {var values = new Set([0, 1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]); return axisData => axisData.filter(x => values.has(x.rawValue));})()","formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"},"grid":{"style":"(function() {var values = new Set([0, 1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]); return (value, index, datum) => ({visible: values.has(value)});})()"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c14e41efe5","dataId":"data_20c168b27827","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.tick.dataFilter","specs.axes.0.label.dataFilter","specs.axes.0.label.formatMethod","specs.axes.0.grid.style","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Specify breaks position
vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(breaks = c(0, 5000, 10000))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c15f1ddae9","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":{"visible":true,"tickStep":1,"dataFilter":"(function() {var values = new Set([0, 5000, 10000]); return axisData => axisData.filter(x => values.has(x.rawValue));})()"},"label":{"dataFilter":"(function() {var values = new Set([0, 5000, 10000]); return axisData => axisData.filter(x => values.has(x.rawValue));})()","formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"},"grid":{"style":"(function() {var values = new Set([0, 5000, 10000]); return (value, index, datum) => ({visible: values.has(value)});})()"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c13d614943","dataId":"data_20c15f1ddae9","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.tick.dataFilter","specs.axes.0.label.dataFilter","specs.axes.0.label.formatMethod","specs.axes.0.grid.style","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Format labels
vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(labels = "~s")

{"x":{"specs":{"type":"common","data":[{"id":"data_20c1566777b8","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \".\",  \"thousands\": \",\",  \"grouping\": [3],  \"currency\": [\"$\", \"\"]}).format(\"~s\"); return function(value) {return \"\" + fmt(value) + \"\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c14e5d3569","dataId":"data_20c1566777b8","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \".\",  \"thousands\": \",\",  \"grouping\": [3],  \"currency\": [\"$\", \"\"]}).format(\"~s\"); return function(value) {return \"\" + fmt(value) + \"\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \".\",  \"thousands\": \",\",  \"grouping\": [3],  \"currency\": [\"$\", \"\"]}).format(\"~s\"); return function(value) {return \"\" + fmt(value) + \"\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.label.formatMethod","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
# Format labels with options
vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(labels = format_num_d3(",", suffix = " TWh", locale = "fr-FR"))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c135f92c1","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \",\",  \"thousands\": \"\\u00a0\",  \"grouping\": [3],  \"currency\": [\"\", \"\\u00a0€\"],  \"percent\": \"\\u202f%\"}).format(\",\"); return function(value) {return \"\" + fmt(value) + \" TWh\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c171656a12","dataId":"data_20c135f92c1","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \",\",  \"thousands\": \"\\u00a0\",  \"grouping\": [3],  \"currency\": [\"\", \"\\u00a0€\"],  \"percent\": \"\\u202f%\"}).format(\",\"); return function(value) {return \"\" + fmt(value) + \" TWh\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \",\",  \"thousands\": \"\\u00a0\",  \"grouping\": [3],  \"currency\": [\"\", \"\\u00a0€\"],  \"percent\": \"\\u202f%\"}).format(\",\"); return function(value) {return \"\" + fmt(value) + \" TWh\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.label.formatMethod","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source)) %>%
  v_scale_y_continuous(labels = format_num_d3(",", suffix = " TWh", locale = "fr-FR"))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c177a3a6c3","values":{"__vchartr_columns__":{"x":[2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023],"y":[7784.29,8052.15,8429.6,8828.690000000001,9305.83,9764.709999999999,10132.17,10689.37,11124.31,11599.64,15965.13,15953.64,16233.18,16574.461,17094,17006.52,16522.65,17480.51,17719.189,17879.41],"fill":["Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Low carbon","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels","Fossil fuels"]}}}],"axes":[{"orient":"left","type":"linear","zero":true,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \",\",  \"thousands\": \"\\u00a0\",  \"grouping\": [3],  \"currency\": [\"\", \"\\u00a0€\"],  \"percent\": \"\\u202f%\"}).format(\",\"); return function(value) {return \"\" + fmt(value) + \" TWh\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_20c18f8b627","dataId":"data_20c177a3a6c3","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"generation"}],"tooltip":{"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \",\",  \"thousands\": \"\\u00a0\",  \"grouping\": [3],  \"currency\": [\"\", \"\\u00a0€\"],  \"percent\": \"\\u202f%\"}).format(\",\"); return function(value) {return \"\" + fmt(value) + \" TWh\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = (function() {var fmt = d3_format_locale({  \"decimal\": \",\",  \"thousands\": \"\\u00a0\",  \"grouping\": [3],  \"currency\": [\"\", \"\\u00a0€\"],  \"percent\": \"\\u202f%\"}).format(\",\"); return function(value) {return \"\" + fmt(value) + \" TWh\";};})();\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.axes.0.label.formatMethod","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value"],"jsHooks":[]}
```
