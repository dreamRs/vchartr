# VChart events

VChart events

## Usage

``` r
v_event(vc, name, params, fun, ...)
```

## Arguments

- vc:

  A chart initialized with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- name:

  Name of the event, e.g. `"click"`.

- params:

  Parameters to specifically monitor events in a certain part of the
  chart.

- fun:

  JavaScript function executed when the event occurs.

- ...:

  Not used.

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

vchart(top_generation) %>% 
  v_bar(aes(country, electricity_generation)) %>% 
  v_event(
    name = "click",
    params = list(level = "mark", type = "bar"),
    fun = JS(
      "e => {",
      " console.log(e);",
      " alert(e.datum.x);",
      "}"
    )
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_24581312","values":{"__vchartr_columns__":{"x":["China","United States","India","Russia","Japan","Brazil","Canada","South Korea","France","Germany"],"y":[9459.59,4249.05,1967.9,1177.47,1013.51,713.1799999999999,634.9,614.1900000000001,514.11,504.79]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_f2a05fe7","dataId":"data_24581312","stack":false,"percent":false,"direction":"vertical","xField":"x","yField":"y","name":"electricity_generation"}]},"lazy":false,"events":[{"name":"click","params":{"level":"mark","type":"bar"},"fun":"e => {\n console.log(e);\n alert(e.datum.x);\n}"}]},"evals":["events.0.fun"],"jsHooks":[]}
```
