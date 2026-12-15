# Colors, legends and themes

``` r

library(vchartr)
data("penguins", package = "palmerpenguins")

mix <- subset(electricity_mix, country %in% c("Germany", "Brazil", "South Korea"))
```

## Single color

Use
[`v_specs_colors()`](https://dreamrs.github.io/vchartr/reference/v_specs_colors.md)
to set the color of a single serie:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_specs_colors("#5E81AC")
```

Or use style options of the layer:

``` r

vchart(top_generation) %>%
  v_bar(
    aes(country, electricity_generation),
    bar = list(style = list(fill = "#A3BE8C", stroke = "#4C566A", lineWidth = 1))
  )
```

## Discrete colors

When using `fill` or `color` aesthetic with a discrete variable, the
[Okabe-Ito](https://jfly.uni-koeln.de/color/) palette is used by
default. Choose another palette with
[`v_scale_fill_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
/
[`v_scale_color_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md),
either a vector of colors or the name of a palette from
[`palette.pals()`](https://rdrr.io/r/grDevices/palette.html):

``` r

vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_scale_fill_discrete("Tableau 10")
```

Assign a color to each value with
[`v_scale_fill_manual()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
/
[`v_scale_color_manual()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md):

``` r

vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_scale_fill_manual(c(
    "oil" = "#80549f",
    "coal" = "#a68832",
    "solar" = "#d66b0d",
    "gas" = "#f20809",
    "wind" = "#72cbb7",
    "hydro" = "#2672b0",
    "nuclear" = "#e4a701"
  ))
```

## Continuous colors

With a numeric variable, a gradient is used. Change colors and limits
with
[`v_scale_colour_gradient()`](https://dreamrs.github.io/vchartr/reference/scale-gradient.md)
/
[`v_scale_fill_gradient()`](https://dreamrs.github.io/vchartr/reference/scale-gradient.md):

``` r

vchart(penguins) %>%
  v_scatter(aes(bill_length_mm, bill_depth_mm, color = body_mass_g)) %>%
  v_scale_colour_gradient(
    name = "Body mass",
    low = "#D8DEE9",
    high = "#2E3440",
    limits = c(2000, 7000)
  )
```

Use more than two colors with
[`v_specs_colors()`](https://dreamrs.github.io/vchartr/reference/v_specs_colors.md):

``` r

vchart(co2_emissions) %>%
  v_heatmap(aes(x = year, y = country, fill = co2_per_capita)) %>%
  v_specs_colors(
    range = c("#FFFFE5", "#FEE391", "#FE9929", "#CC4C02", "#662506")
  )
```

## Legends

Legends are displayed automatically when needed. Modify their position
and appearance with
[`v_specs_legend()`](https://dreamrs.github.io/vchartr/reference/v_specs_legend.md):

``` r

vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_specs_legend(
    orient = "right",
    position = "start",
    title = list(visible = TRUE, text = "Source")
  )
```

Use another shape for items, and hide a series by clicking on its item
(the default behavior), or highlight it on hover with `focus`:

``` r

vchart(co2_emissions[co2_emissions$country %in% c("China", "India", "United States"), ]) %>%
  v_line(aes(year, co2, color = country)) %>%
  v_specs_legend(
    orient = "top",
    position = "start",
    item = list(
      focus = TRUE,
      shape = list(style = list(symbolType = "roundLine"))
    )
  )
```

Hide the legend:

``` r

vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_specs_legend(visible = FALSE)
```

## Themes

[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md)
modifies the default theme of the chart: color palette, background, font
colors, …

``` r

vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_theme(
    .backgroundColor = "#2E3440",
    .primaryFontColor = "#ECEFF4",
    .secondaryFontColor = "#D8DEE9",
    .axisLabelFontColor = "#D8DEE9",
    .axisGridColor = "#4C566A",
    .colorPalette = c("#88C0D0", "#81A1C1", "#5E81AC", "#BF616A", "#D08770", "#EBCB8B", "#A3BE8C")
  )
```

Any option of the theme can be modified, see [VChart theme
documentation](https://www.visactor.io/vchart/guide/tutorial_docs/Theme/Theme_Config_Rule):

``` r

vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_theme(
    component = list(
      axis = list(
        grid = list(style = list(stroke = "#BF616A", lineDash = list(2, 2)))
      )
    )
  )
```
