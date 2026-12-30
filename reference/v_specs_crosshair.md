# Add crosshair to chart

Add crosshair to chart

## Usage

``` r
v_specs_crosshair(vc, ...)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- ...:

  Options for the legend, see examples or [online
  documentation](https://www.visactor.io/vchart/option/commonChart#crosshair).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

data.frame(month = month.abb, value = sample(1:50, 12)) %>% 
  vchart() %>% 
  v_line(aes(month, value)) %>% 
  v_specs_crosshair(
    xField = list(
      visible = TRUE,
      line = list(type = "rect"), 
      defaultSelect = list(
        axisIndex = 0, 
        datum = "May"
      ), 
      label = list(visible = TRUE)
    ), 
    yField = list(
      visible = TRUE, 
      defaultSelect = list(
        axisIndex = 1,
        datum = 30
      ), 
      line = list(
        style = list(
          lineWidth = 1, 
          opacity = 1, 
          stroke = "#000", 
          lineDash = c(2, 2)
        )
      ),
      label = list(visible = TRUE)
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef12c8a150f","values":{"__vchartr_columns__":{"x":["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"],"y":[40,7,28,50,12,3,16,8,46,2,49,18]}}}],"series":[{"type":"line","name":"value","id":"serie_1ef114396fa1","dataId":"data_1ef12c8a150f","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}},"crosshair":[{"xField":{"visible":true,"line":{"type":"rect"},"defaultSelect":{"axisIndex":0,"datum":"May"},"label":{"visible":true}},"yField":{"visible":true,"defaultSelect":{"axisIndex":1,"datum":30},"line":{"style":{"lineWidth":1,"opacity":1,"stroke":"#000","lineDash":[2,2]}},"label":{"visible":true}}}]},"lazy":false},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
```
