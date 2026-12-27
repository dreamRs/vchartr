# Create a BoxPlot

Create a BoxPlot

## Usage

``` r
v_boxplot(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  ...,
  outliers = TRUE,
  args_outliers = NULL,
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

  Arguments passed to [JavaScript
  methods](https://www.visactor.io/vchart/option/boxPlotChart).

- outliers:

  Display or not outliers.

- args_outliers:

  Options for outliers points, e.g.
  `list(style = list(fill = "firebrick"))`, see [online
  documentation](https://www.visactor.io/vchart/option/boxPlotChart#outlier).

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Details

Statistics are computed in R with
[`ggplot2::geom_boxplot()`](https://ggplot2.tidyverse.org/reference/geom_boxplot.html).
Boxplots are displayed on a discrete x-axis, use `color` aesthetic to
compare groups.

## Examples

``` r

library(vchartr)

data("penguins", package = "palmerpenguins")

vchart(penguins) %>% 
  v_boxplot(aes(species, flipper_length_mm))
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed75f3e90fb","values":[{"x":"Adelie","ymin":174,"lower":186,"middle":190,"upper":195,"ymax":208,"outliers":[172,210]},{"x":"Chinstrap","ymin":178,"lower":191,"middle":196,"upper":201,"ymax":212,"outliers":[]},{"x":"Gentoo","ymin":203,"lower":212,"middle":216,"upper":221,"ymax":231,"outliers":[]}]}],"series":[{"type":"boxPlot","id":"serie_1ed72cd700b","dataId":"data_1ed75f3e90fb","direction":"vertical","xField":"x","yField":["ymax","middle","lower","upper","ymin"],"minField":"ymin","q1Field":"lower","medianField":"middle","q3Field":"upper","maxField":"ymax","outliersField":"outliers","tooltip":{"mark":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]},"dimension":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false}]},"lazy":false},"evals":["specs.series.0.tooltip.mark.title.value","specs.series.0.tooltip.mark.content.0.key","specs.series.0.tooltip.mark.content.0.value","specs.series.0.tooltip.mark.content.1.key","specs.series.0.tooltip.mark.content.1.value","specs.series.0.tooltip.mark.content.2.key","specs.series.0.tooltip.mark.content.2.value","specs.series.0.tooltip.mark.content.3.key","specs.series.0.tooltip.mark.content.3.value","specs.series.0.tooltip.mark.content.4.key","specs.series.0.tooltip.mark.content.4.value","specs.series.0.tooltip.dimension.title.value","specs.series.0.tooltip.dimension.content.0.key","specs.series.0.tooltip.dimension.content.0.value","specs.series.0.tooltip.dimension.content.1.key","specs.series.0.tooltip.dimension.content.1.value","specs.series.0.tooltip.dimension.content.2.key","specs.series.0.tooltip.dimension.content.2.value","specs.series.0.tooltip.dimension.content.3.key","specs.series.0.tooltip.dimension.content.3.value","specs.series.0.tooltip.dimension.content.4.key","specs.series.0.tooltip.dimension.content.4.value"],"jsHooks":[]}
vchart(penguins) %>% 
  v_boxplot(aes(species, flipper_length_mm, color = sex))
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed746b92949","values":[{"x":"Adelie","ymin":176,"lower":185,"middle":188,"upper":191,"ymax":199,"outliers":[174,172,202],"colour":"female"},{"x":"Adelie","ymin":178,"lower":189,"middle":193,"upper":197,"ymax":208,"outliers":210,"colour":"male"},{"x":"Adelie","ymin":179,"lower":180,"middle":186,"upper":190,"ymax":193,"outliers":[],"colour":"NA"},{"x":"Chinstrap","ymin":178,"lower":187.25,"middle":192,"upper":195.75,"ymax":202,"outliers":[],"colour":"female"},{"x":"Chinstrap","ymin":187,"lower":196,"middle":200.5,"upper":203,"ymax":212,"outliers":[],"colour":"male"},{"x":"Gentoo","ymin":203,"lower":210,"middle":212,"upper":215,"ymax":222,"outliers":[],"colour":"female"},{"x":"Gentoo","ymin":208,"lower":218,"middle":221,"upper":225,"ymax":231,"outliers":[],"colour":"male"},{"x":"Gentoo","ymin":215.5,"lower":215.5,"middle":216,"upper":216.25,"ymax":217,"outliers":214,"colour":"NA"}]}],"series":[{"type":"boxPlot","id":"serie_1ed774277b3a","dataId":"data_1ed746b92949","direction":"vertical","xField":["x","colour"],"yField":["ymax","middle","lower","upper","ymin"],"minField":"ymin","q1Field":"lower","medianField":"middle","q3Field":"upper","maxField":"ymax","outliersField":"outliers","seriesField":"colour","tooltip":{"mark":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]},"dimension":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.series.0.tooltip.mark.title.value","specs.series.0.tooltip.mark.content.0.key","specs.series.0.tooltip.mark.content.0.value","specs.series.0.tooltip.mark.content.1.key","specs.series.0.tooltip.mark.content.1.value","specs.series.0.tooltip.mark.content.2.key","specs.series.0.tooltip.mark.content.2.value","specs.series.0.tooltip.mark.content.3.key","specs.series.0.tooltip.mark.content.3.value","specs.series.0.tooltip.mark.content.4.key","specs.series.0.tooltip.mark.content.4.value","specs.series.0.tooltip.dimension.title.value","specs.series.0.tooltip.dimension.content.0.key","specs.series.0.tooltip.dimension.content.0.value","specs.series.0.tooltip.dimension.content.1.key","specs.series.0.tooltip.dimension.content.1.value","specs.series.0.tooltip.dimension.content.2.key","specs.series.0.tooltip.dimension.content.2.value","specs.series.0.tooltip.dimension.content.3.key","specs.series.0.tooltip.dimension.content.3.value","specs.series.0.tooltip.dimension.content.4.key","specs.series.0.tooltip.dimension.content.4.value"],"jsHooks":[]}

data("mpg", package = "ggplot2")

vchart(mpg) %>% 
  v_boxplot(aes(as.character(year), hwy))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed7156b120f","values":[{"x":"1999","ymin":15,"lower":17,"middle":25,"upper":26,"ymax":35,"outliers":[44,44,41]},{"x":"2008","ymin":12,"lower":18,"middle":24,"upper":28,"ymax":37,"outliers":[]}]}],"series":[{"type":"boxPlot","id":"serie_1ed7211c6e5","dataId":"data_1ed7156b120f","direction":"vertical","xField":"x","yField":["ymax","middle","lower","upper","ymin"],"minField":"ymin","q1Field":"lower","medianField":"middle","q3Field":"upper","maxField":"ymax","outliersField":"outliers","tooltip":{"mark":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]},"dimension":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false}]},"lazy":false},"evals":["specs.series.0.tooltip.mark.title.value","specs.series.0.tooltip.mark.content.0.key","specs.series.0.tooltip.mark.content.0.value","specs.series.0.tooltip.mark.content.1.key","specs.series.0.tooltip.mark.content.1.value","specs.series.0.tooltip.mark.content.2.key","specs.series.0.tooltip.mark.content.2.value","specs.series.0.tooltip.mark.content.3.key","specs.series.0.tooltip.mark.content.3.value","specs.series.0.tooltip.mark.content.4.key","specs.series.0.tooltip.mark.content.4.value","specs.series.0.tooltip.dimension.title.value","specs.series.0.tooltip.dimension.content.0.key","specs.series.0.tooltip.dimension.content.0.value","specs.series.0.tooltip.dimension.content.1.key","specs.series.0.tooltip.dimension.content.1.value","specs.series.0.tooltip.dimension.content.2.key","specs.series.0.tooltip.dimension.content.2.value","specs.series.0.tooltip.dimension.content.3.key","specs.series.0.tooltip.dimension.content.3.value","specs.series.0.tooltip.dimension.content.4.key","specs.series.0.tooltip.dimension.content.4.value"],"jsHooks":[]}
vchart(mpg) %>% 
  v_boxplot(aes(class, hwy))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed73e048e02","values":[{"x":"2seater","ymin":23,"lower":24,"middle":25,"upper":26,"ymax":26,"outliers":[]},{"x":"compact","ymin":23,"lower":26,"middle":27,"upper":29,"ymax":33,"outliers":[35,37,35,44]},{"x":"midsize","ymin":23,"lower":26,"middle":27,"upper":29,"ymax":32,"outliers":[]},{"x":"minivan","ymin":21,"lower":22,"middle":23,"upper":24,"ymax":24,"outliers":17},{"x":"pickup","ymin":15,"lower":16,"middle":17,"upper":18,"ymax":20,"outliers":[12,12,12,22]},{"x":"subcompact","ymin":20,"lower":24.5,"middle":26,"upper":30.5,"ymax":36,"outliers":[44,41]},{"x":"suv","ymin":14,"lower":17,"middle":17.5,"upper":19,"ymax":22,"outliers":[12,12,25,24,27,25,26,23]}]}],"series":[{"type":"boxPlot","id":"serie_1ed77ec6355b","dataId":"data_1ed73e048e02","direction":"vertical","xField":"x","yField":["ymax","middle","lower","upper","ymin"],"minField":"ymin","q1Field":"lower","medianField":"middle","q3Field":"upper","maxField":"ymax","outliersField":"outliers","tooltip":{"mark":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]},"dimension":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false}]},"lazy":false},"evals":["specs.series.0.tooltip.mark.title.value","specs.series.0.tooltip.mark.content.0.key","specs.series.0.tooltip.mark.content.0.value","specs.series.0.tooltip.mark.content.1.key","specs.series.0.tooltip.mark.content.1.value","specs.series.0.tooltip.mark.content.2.key","specs.series.0.tooltip.mark.content.2.value","specs.series.0.tooltip.mark.content.3.key","specs.series.0.tooltip.mark.content.3.value","specs.series.0.tooltip.mark.content.4.key","specs.series.0.tooltip.mark.content.4.value","specs.series.0.tooltip.dimension.title.value","specs.series.0.tooltip.dimension.content.0.key","specs.series.0.tooltip.dimension.content.0.value","specs.series.0.tooltip.dimension.content.1.key","specs.series.0.tooltip.dimension.content.1.value","specs.series.0.tooltip.dimension.content.2.key","specs.series.0.tooltip.dimension.content.2.value","specs.series.0.tooltip.dimension.content.3.key","specs.series.0.tooltip.dimension.content.3.value","specs.series.0.tooltip.dimension.content.4.key","specs.series.0.tooltip.dimension.content.4.value"],"jsHooks":[]}
vchart(mpg) %>% 
  v_boxplot(aes(class, hwy, color = as.character(year)))

{"x":{"specs":{"type":"common","data":[{"id":"data_1ed73e74e8e4","values":[{"x":"2seater","ymin":23,"lower":23.75,"middle":24.5,"upper":25.25,"ymax":26,"outliers":[],"colour":"1999"},{"x":"2seater","ymin":24,"lower":24.5,"middle":25,"upper":25.5,"ymax":26,"outliers":[],"colour":"2008"},{"x":"compact","ymin":23,"lower":26,"middle":26,"upper":29,"ymax":33,"outliers":[35,44],"colour":"1999"},{"x":"compact","ymin":25,"lower":27,"middle":29,"upper":29.75,"ymax":31,"outliers":[37,35],"colour":"2008"},{"x":"midsize","ymin":25,"lower":26,"middle":26,"upper":27,"ymax":27,"outliers":[24,29,29,29],"colour":"1999"},{"x":"midsize","ymin":23,"lower":26,"middle":28,"upper":30,"ymax":32,"outliers":[],"colour":"2008"},{"x":"minivan","ymin":21,"lower":22,"middle":22,"upper":23.5,"ymax":24,"outliers":[],"colour":"1999"},{"x":"minivan","ymin":23,"lower":23,"middle":23,"upper":24,"ymax":24,"outliers":17,"colour":"2008"},{"x":"pickup","ymin":15,"lower":15.75,"middle":17,"upper":17,"ymax":17,"outliers":[20,20,19],"colour":"1999"},{"x":"pickup","ymin":12,"lower":16,"middle":17,"upper":19,"ymax":22,"outliers":[],"colour":"2008"},{"x":"subcompact","ymin":21,"lower":26,"middle":26,"upper":32,"ymax":41,"outliers":44,"colour":"1999"},{"x":"subcompact","ymin":20,"lower":24,"middle":26.5,"upper":29,"ymax":36,"outliers":[],"colour":"2008"},{"x":"suv","ymin":17,"lower":17,"middle":17,"upper":17,"ymax":17,"outliers":[15,16,15,19,20,15,15,16,25,24,20,20,19,15],"colour":"1999"},{"x":"suv","ymin":14,"lower":17,"middle":18,"upper":20,"ymax":23,"outliers":[12,12,27,25,26],"colour":"2008"}]}],"series":[{"type":"boxPlot","id":"serie_1ed74050b710","dataId":"data_1ed73e74e8e4","direction":"vertical","xField":["x","colour"],"yField":["ymax","middle","lower","upper","ymin"],"minField":"ymin","q1Field":"lower","medianField":"middle","q3Field":"upper","maxField":"ymax","outliersField":"outliers","seriesField":"colour","tooltip":{"mark":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]},"dimension":{"title":{"value":"datum => datum.x"},"content":[{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Max\"","value":"datum => datum[\"ymax\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q3\"","value":"datum => datum[\"upper\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Median\"","value":"datum => datum[\"middle\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Q1\"","value":"datum => datum[\"lower\"]"},{"key":"datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + \"Min\"","value":"datum => datum[\"ymin\"]"}]}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false}],"color":["#E69F00","#56B4E9","#009E73","#F0E442","#0072B2","#D55E00","#CC79A7","#999999"],"legends":[{"visible":true}]},"lazy":false,"default_palette":true},"evals":["specs.series.0.tooltip.mark.title.value","specs.series.0.tooltip.mark.content.0.key","specs.series.0.tooltip.mark.content.0.value","specs.series.0.tooltip.mark.content.1.key","specs.series.0.tooltip.mark.content.1.value","specs.series.0.tooltip.mark.content.2.key","specs.series.0.tooltip.mark.content.2.value","specs.series.0.tooltip.mark.content.3.key","specs.series.0.tooltip.mark.content.3.value","specs.series.0.tooltip.mark.content.4.key","specs.series.0.tooltip.mark.content.4.value","specs.series.0.tooltip.dimension.title.value","specs.series.0.tooltip.dimension.content.0.key","specs.series.0.tooltip.dimension.content.0.value","specs.series.0.tooltip.dimension.content.1.key","specs.series.0.tooltip.dimension.content.1.value","specs.series.0.tooltip.dimension.content.2.key","specs.series.0.tooltip.dimension.content.2.value","specs.series.0.tooltip.dimension.content.3.key","specs.series.0.tooltip.dimension.content.3.value","specs.series.0.tooltip.dimension.content.4.key","specs.series.0.tooltip.dimension.content.4.value"],"jsHooks":[]}
```
