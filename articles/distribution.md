# Distributions

``` r

library(vchartr)
data("penguins", package = "palmerpenguins")
data("mpg", package = "ggplot2")
```

Several functions help to visualize the distribution of a variable:
[`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md),
[`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md),
[`v_jitter()`](https://dreamrs.github.io/vchartr/reference/v_jitter.md)
and
[`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md).
Statistics (bins, quartiles, jittered positions, smoothed values) are
computed in R with {ggplot2}, then displayed with VChart.

## Histogram

Create an histogram with
[`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md), by
default 30 bins are used:

``` r

vchart(penguins) %>%
  v_hist(aes(flipper_length_mm))
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

Control the number of bins with `bins` or their width with `binwidth`,
and customize bars style:

``` r

vchart(penguins) %>%
  v_hist(
    aes(flipper_length_mm),
    binwidth = 2,
    bar = list(
      style = list(
        fill = "#5E81AC",
        stroke = "white",
        lineWidth = 1
      )
    )
  ) %>%
  v_labs(x = "Flipper length (mm)", y = "Count")
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

Use `fill` aesthetic to compare groups, bars can be stacked with
`stack = TRUE`:

``` r

vchart(penguins) %>%
  v_hist(
    aes(flipper_length_mm, fill = species),
    bar = list(style = list(fillOpacity = 0.6))
  )
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

``` r

vchart(penguins) %>%
  v_hist(aes(flipper_length_mm, fill = species), stack = TRUE)
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

An histogram is a layer like others, it can be combined with lines or
annotations:

``` r

flipper <- na.omit(penguins$flipper_length_mm)
dens <- density(flipper)

vchart(penguins) %>%
  v_hist(
    aes(flipper_length_mm),
    yField = "density", # display density instead of count
    name = "Histogram"
  ) %>%
  v_line(
    aes(x, y),
    data = data.frame(x = dens$x, y = dens$y),
    name = "Density"
  ) %>%
  v_mark_vline(x = mean(flipper), .label.text = "Mean") %>%
  v_scale_y_continuous(labels = ".3f")
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

## Boxplot

Create boxplots with
[`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md),
outliers are displayed as points:

``` r

vchart(penguins) %>%
  v_boxplot(aes(species, flipper_length_mm))
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
#> Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
```

Use `color` aesthetic to display boxplots by group:

``` r

vchart(penguins) %>%
  v_boxplot(aes(species, flipper_length_mm, color = sex))
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
#> Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
```

Hide outliers with `outliers = FALSE`, and customize boxes:

``` r

vchart(mpg) %>%
  v_boxplot(
    aes(class, hwy),
    outliers = FALSE,
    boxPlot = list(
      style = list(
        fill = "#A3BE8C",
        stroke = "#4C566A"
      )
    )
  ) %>%
  v_labs(x = NULL, y = "Highway miles per gallon")
```

## Jittered points

[`v_jitter()`](https://dreamrs.github.io/vchartr/reference/v_jitter.md)
adds a small amount of random variation to the location of each point,
useful to show all observations in a discrete category:

``` r

vchart(penguins) %>%
  v_jitter(aes(species, bill_length_mm, color = species))
```

Control the amount of jittering with `width` and `height`:

``` r

vchart(mpg) %>%
  v_jitter(aes(cyl, hwy), width = 0.25)
```

## Smoothed conditional means

[`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md)
displays a smoothed line with a confidence interval, using the same
methods as
[`ggplot2::geom_smooth()`](https://ggplot2.tidyverse.org/reference/geom_smooth.html):

``` r

vchart(mpg, aes(displ, hwy)) %>%
  v_scatter() %>%
  v_smooth()
#> `geom_smooth()` using method = 'loess' and formula = 'y ~ x'
```

Use a linear model and one line per group:

``` r

vchart(penguins, aes(bill_length_mm, bill_depth_mm, color = species)) %>%
  v_scatter() %>%
  v_smooth(method = "lm", se = FALSE)
#> `geom_smooth()` using formula = 'y ~ x'
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_smooth()`).
```
