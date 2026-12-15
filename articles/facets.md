# Facets

``` r

library(vchartr)
data("mpg", package = "ggplot2")
```

[`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md)
splits a chart into a matrix of panels, one for each value of one or
more variables, like
[`ggplot2::facet_wrap()`](https://ggplot2.tidyverse.org/reference/facet_wrap.html).

## Basic usage

Use [`vars()`](https://dreamrs.github.io/vchartr/reference/vars.md) to
supply faceting variables:

``` r

vchart(mpg, height = 600) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(class))
```

## Rows and columns

Control the number of rows and columns with `nrow` and `ncol`:

``` r

vchart(mpg) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(drv), ncol = 3)
```

## Several variables and labels

Facet by multiple variables, and control how labels are printed with
`labeller`:

``` r

vchart(mpg, height = 600) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(cyl, drv), labeller = ggplot2::label_both)
```

Change the order of the panels by changing the levels of the underlying
factor:

``` r

mpg$class2 <- reorder(mpg$class, mpg$displ)
vchart(mpg) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(class2), ncol = 4)
```

## Scales

By default, the same scales are used for all panels. Allow scales to
vary across panels with `scales`:

``` r

vchart(mpg, height = 600) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(class), scales = "free")
```

## Other charts

Facets work with other chart types, for example lines and bars:

``` r

subset(co2_emissions, country %in% c("China", "India", "United States", "Germany")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita)) %>%
  v_facet_wrap(vars(country), ncol = 2, scales = "free_y")
```

``` r

vchart(electricity_mix) %>%
  v_bar(aes(source, generation)) %>%
  v_facet_wrap(vars(country), ncol = 5)
```

## Title

Add a title with
[`v_labs()`](https://dreamrs.github.io/vchartr/reference/v_labs.md)
before
[`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md)
so that it’s placed above the panels:

``` r

vchart(mpg) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_labs(title = "Highway miles per gallon by engine displacement") %>%
  v_facet_wrap(vars(drv), ncol = 3)
```

## Limitations

- All layers must use the data of the chart: layers using their own data
  or computing statistics
  ([`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md),
  [`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md),
  [`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md))
  are not supported yet with facets.
- Legends are not placed in the grid of panels and may overlap them,
  hide them with `v_specs_legend(visible = FALSE)` if needed.
