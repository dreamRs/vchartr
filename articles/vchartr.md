# vchartr

``` r

library(vchartr)
```

{vchartr} creates interactive charts in R with the JavaScript library
[VChart](https://www.visactor.io/vchart). Charts can be used in the
RStudio viewer, R Markdown and Quarto documents, and Shiny applications.

## Installation

Install from [CRAN](https://CRAN.R-project.org/package=vchartr) with:

``` r

install.packages("vchartr")
```

Or install the development version from
[GitHub](https://github.com/dreamRs/vchartr) with:

``` r

# install.packages("remotes")
remotes::install_github("dreamRs/vchartr")
```

## Overview

The following charts (and more) can be produced:

![charts-overview](figures/vchart-types.png)

charts-overview

Interactive examples are available in the
[gallery](https://dreamrs.github.io/vchartr/articles/charts.html).

## Create a chart

Start by initializing a chart with
[`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md),
then add a layer according to the type of chart you want to make.
Variables are mapped to aesthetics with
[`aes()`](https://dreamrs.github.io/vchartr/reference/aes.md), as in
{ggplot2}:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar))
```

![v_line](figures/v_line.png)

v_line

Layers can be combined, and each layer can use its own data or mapping:

``` r

vchart(temperatures, aes(date)) %>%
  v_area(
    aes(ymin = low, ymax = high),
    name = "Low/high between 2019 and 2023",
    area = list(style = list(fill = "#848585", fillOpacity = 0.3))
  ) %>%
  v_line(
    aes(y = `2024`),
    name = "2024",
    line = list(style = list(stroke = "firebrick"))
  ) %>%
  v_specs_legend(visible = TRUE, orient = "top")
```

![v_layers](figures/v_layers.png)

v_layers

Available layers are:
[`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md),
[`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md),
[`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md),
[`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md),
[`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md),
[`v_jitter()`](https://dreamrs.github.io/vchartr/reference/v_jitter.md),
[`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md),
[`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md),
[`v_pie()`](https://dreamrs.github.io/vchartr/reference/v_pie.md),
[`v_radar()`](https://dreamrs.github.io/vchartr/reference/v_radar.md),
[`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md),
[`v_waterfall()`](https://dreamrs.github.io/vchartr/reference/v_waterfall.md),
[`v_treemap()`](https://dreamrs.github.io/vchartr/reference/v_treemap.md),
[`v_sunburst()`](https://dreamrs.github.io/vchartr/reference/v_sunburst.md),
[`v_circlepacking()`](https://dreamrs.github.io/vchartr/reference/v_circlepacking.md),
[`v_sankey()`](https://dreamrs.github.io/vchartr/reference/v_sankey.md),
[`v_venn()`](https://dreamrs.github.io/vchartr/reference/v_venn.md),
[`v_wordcloud()`](https://dreamrs.github.io/vchartr/reference/v_wordcloud.md),
[`v_gauge()`](https://dreamrs.github.io/vchartr/reference/v_gauge.md)
and
[`v_progress()`](https://dreamrs.github.io/vchartr/reference/v_progress.md).
Maps are created with
[`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md).

## Customize scales

Modify how data is represented on axes with `v_scale_*()` functions:
title, breaks, limits and format of labels:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(
    date_breaks = "2 years",
    date_labels = "MM-YYYY",
    name = "Date"
  ) %>%
  v_scale_y_continuous(
    labels = "~s",
    name = "Electricity generation"
  )
```

![v_scales](figures/v_scales.png)

v_scales

Colors are also controlled with scales, for example
[`v_scale_fill_manual()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
or
[`v_scale_colour_gradient()`](https://dreamrs.github.io/vchartr/reference/scale-gradient.md).

## Set options

Add titles with
[`v_labs()`](https://dreamrs.github.io/vchartr/reference/v_labs.md), and
configure legend, tooltip, data zoom, … with `v_specs_*()` functions:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_specs_datazoom() %>%
  v_labs(
    title = "Solar electricity generation in France",
    subtitle = "Monthly data in GWh"
  )
```

![v_specs](figures/v_specs.png)

v_specs

Any option of VChart can be set with
[`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md),
see all options available in the [VChart
documentation](https://www.visactor.io/vchart/option/commonChart).

## Learn more

Articles on the [package website](https://dreamrs.github.io/vchartr/)
cover:

- **Chart types**:
  [bar](https://dreamrs.github.io/vchartr/articles/bar.html), [line and
  area](https://dreamrs.github.io/vchartr/articles/line.html),
  [scatter](https://dreamrs.github.io/vchartr/articles/scatter.html),
  [pie](https://dreamrs.github.io/vchartr/articles/pie.html),
  [distributions](https://dreamrs.github.io/vchartr/articles/distribution.html),
  [hierarchical
  data](https://dreamrs.github.io/vchartr/articles/hierarchical.html),
  [flows and
  sets](https://dreamrs.github.io/vchartr/articles/flows.html), [other
  charts](https://dreamrs.github.io/vchartr/articles/other-charts.html)
  and [maps](https://dreamrs.github.io/vchartr/articles/maps.html).
- **Customization**: [axes and
  scales](https://dreamrs.github.io/vchartr/articles/axes.html), [colors
  and
  legends](https://dreamrs.github.io/vchartr/articles/colors-legends.html),
  [themes and
  appearance](https://dreamrs.github.io/vchartr/articles/themes.html),
  [dataviz
  themes](https://dreamrs.github.io/vchartr/articles/dataviz-themes.html),
  [titles, labels and
  tooltips](https://dreamrs.github.io/vchartr/articles/labels-tooltips.html),
  [annotations](https://dreamrs.github.io/vchartr/articles/annotations.html)
  and [VChart
  options](https://dreamrs.github.io/vchartr/articles/specs.html).
- **Features**:
  [facets](https://dreamrs.github.io/vchartr/articles/facets.html),
  [animation and
  filters](https://dreamrs.github.io/vchartr/articles/player-select.html),
  [interactions and
  Shiny](https://dreamrs.github.io/vchartr/articles/interactions.html)
  and [large
  datasets](https://dreamrs.github.io/vchartr/articles/large-data.html).
