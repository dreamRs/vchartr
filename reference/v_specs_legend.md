# Set legend options

Set legend options

## Usage

``` r
v_specs_legend(vc, ..., add = FALSE)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- ...:

  Options for the legend, see examples or [online
  documentation](https://www.visactor.io/vchart/guide/tutorial_docs/Chart_Concepts/Legend).

- add:

  Add the legend to exiting ones or overwrite all previous legends.

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r
library(vchartr)
data("mpg", package = "ggplot2")

vchart(table(Class = mpg$class, Year = mpg$year)) %>%
  v_bar(aes(Class, Freq, fill = Year)) %>%
  v_specs_legend(
    title = list(text = "Title", visible = TRUE),
    orient = "right",
    position = "start",
    item = list(focus = TRUE)
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_61047417","values":{"__vchartr_columns__":{"x":["2seater","compact","midsize","minivan","pickup","subcompact","suv","2seater","compact","midsize","minivan","pickup","subcompact","suv"],"y":[2,25,20,6,16,19,29,3,22,21,5,17,16,33],"fill":["1999","1999","1999","1999","1999","1999","1999","2008","2008","2008","2008","2008","2008","2008"]}}}],"axes":[{"orient":"left","type":"linear"},{"orient":"bottom","type":"band"}],"series":[{"type":"bar","id":"serie_44e8e18a","dataId":"data_61047417","seriesField":"fill","stack":false,"percent":false,"direction":"vertical","xField":["x","fill"],"yField":"y","name":"Freq"}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"title":{"text":"Title","visible":true},"orient":"right","position":"start","item":{"focus":true}}]},"lazy":false,"default_palette":true},"evals":[],"jsHooks":[]}
```
