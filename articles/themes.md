# Themes and appearance

``` r

library(vchartr)
```

The appearance of a chart (fonts, colors, axes, legend, tooltip, …) is
controlled by a **theme**. With
[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md),
you can modify any part of the theme of a chart: the defaults used by
all elements. This article shows how to modify the appearance of a chart
step by step, then how to create a reusable theme to apply the same look
to all your charts. For ready to use themes (*The Economist*, *Financial
Times*, ggplot2, …), see [Dataviz
themes](https://dreamrs.github.io/vchartr/articles/dataviz-themes.md).

We use this chart in examples:

``` r

mix <- subset(electricity_mix, country %in% c("Germany", "Brazil", "South Korea"))

chart <- vchart(mix) %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_labs(
    title = "Electricity generation by source",
    subtitle = "Data for 2023, in TWh"
  )
chart
```

## Structure of a theme

A theme is a list of options, the main ones are:

| Option | Description |
|----|----|
| `background`, `padding` | Background color and space around the chart. |
| `fontFamily` | Font used for all texts. |
| `token` | Default font sizes (`fontSize`, `l1FontSize` to `l6FontSize`). |
| `colorScheme` | Color palette for series, and colors used by components (texts, axes, backgrounds). Set with [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md) arguments starting with a `.`. |
| `component` | Style of components: `axis`, `axisX`, `axisY`, `discreteLegend`, `colorLegend`, `tooltip`, `title`, `crosshair`, `dataZoom`, … |
| `markByName` | Style of graphical elements by name: `bar`, `line`, `point`, `area`, `label`, … |

All options are described in the [VChart theme
documentation](https://www.visactor.io/vchart/guide/tutorial_docs/Theme/Theme_Config_Rule).

Options set directly on the chart (with layers arguments or
`v_specs_*()` functions) take precedence over the theme. A theme is a
good place to define defaults, while specific options are set on each
chart.

## Background and spacing

``` r

chart %>%
  v_theme(
    background = "#FAF7F0",
    padding = list(top = 30, right = 40, bottom = 20, left = 20)
  )
```

## Fonts

Change the font for all texts with `fontFamily`, and the default sizes
with `token`. Use fonts available on the computer of people viewing the
chart, or fonts loaded in the page (for example in a Shiny application
or a Quarto document):

``` r

chart %>%
  v_theme(
    fontFamily = "Georgia, 'Times New Roman', serif",
    token = list(
      l2FontSize = 22, # title
      l4FontSize = 15, # subtitle, tooltip
      l5FontSize = 13  # axes labels, legend
    )
  )
```

## Colors

The `.colorPalette` argument sets the colors used for series, other
arguments starting with `.` set colors used by components:

``` r

chart %>%
  v_theme(
    .colorPalette = c("#264653", "#2A9D8F", "#8AB17D", "#E9C46A", "#F4A261", "#E76F51", "#9C6644"),
    .primaryFontColor = "#2E3440",
    .secondaryFontColor = "#5E81AC",
    .axisLabelFontColor = "#4C566A",
    .axisGridColor = "#ECEFF4",
    .axisDomainColor = "#4C566A"
  )
```

Colors set with scales functions
([`v_scale_fill_manual()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md),
…) take precedence over the palette of the theme.

## Axes

Style all axes with `axis`, or only horizontal / vertical axes with
`axisX` / `axisY`. Each axis has a `label`, a `title`, a `domainLine`
(the line of the axis), `tick`s and a `grid`:

``` r

chart %>%
  v_theme(
    component = list(
      axis = list(
        label = list(style = list(fill = "#4C566A", fontSize = 13))
      ),
      axisX = list(
        domainLine = list(visible = TRUE, style = list(stroke = "#2E3440", lineWidth = 2)),
        tick = list(visible = TRUE, style = list(stroke = "#2E3440"))
      ),
      axisY = list(
        grid = list(style = list(stroke = "#D8DEE9", lineDash = list(4, 4)))
      )
    )
  )
```

## Legend

Discrete legends are styled with `discreteLegend`, continuous ones with
`colorLegend` and `sizeLegend`:

``` r

chart %>%
  v_theme(
    component = list(
      discreteLegend = list(
        orient = "right",
        title = list(
          visible = TRUE,
          text = "Source",
          textStyle = list(fontWeight = "bold")
        ),
        item = list(
          shape = list(style = list(symbolType = "circle")),
          label = list(style = list(fill = "#4C566A", fontSize = 13))
        )
      )
    )
  )
```

## Title

``` r

chart %>%
  v_theme(
    component = list(
      title = list(
        align = "center",
        textStyle = list(fill = "#5E81AC", fontSize = 22),
        subtextStyle = list(fill = "#4C566A", fontStyle = "italic")
      )
    )
  )
```

## Tooltip

The tooltip has a `panel` (background, border, shadow) and texts for the
title (`titleLabel`), the keys (`keyLabel`) and the values
(`valueLabel`):

``` r

chart %>%
  v_theme(
    component = list(
      tooltip = list(
        panel = list(
          backgroundColor = "#2E3440",
          border = list(radius = 8),
          shadow = list(blur = 0)
        ),
        titleLabel = list(fontColor = "#ECEFF4"),
        keyLabel = list(fontColor = "#D8DEE9"),
        valueLabel = list(fontColor = "#EBCB8B")
      )
    )
  )
```

## Graphical elements

Change the default style of bars, lines, points, areas or labels with
`markByName`:

``` r

chart %>%
  v_theme(
    markByName = list(
      bar = list(
        style = list(cornerRadius = 6, stroke = "#FFFFFF", lineWidth = 1)
      )
    )
  )
```

``` r

subset(co2_emissions, country %in% c("China", "India", "United States")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita, color = country)) %>%
  v_theme(
    markByName = list(
      line = list(style = list(lineWidth = 3, curveType = "monotone")),
      point = list(style = list(size = 4))
    )
  )
```

## Tufte theme

[`v_theme_tufte()`](https://dreamrs.github.io/vchartr/reference/v_theme_tufte.md)
is a ready to use theme following principles of Edward Tufte: what
doesn’t represent data is removed. For bars, the grid is drawn over the
bars with the color of the background:

``` r

subset(electricity_mix, country == "France") %>%
  vchart() %>%
  v_bar(aes(source, generation)) %>%
  v_labs(title = "Electricity generation", subtitle = "France, 2023, in TWh") %>%
  v_theme_tufte()
```

With points and lines,
[`v_range_frame()`](https://dreamrs.github.io/vchartr/reference/v_range_frame.md)
limits the axes to the range of data and displays minimum and maximum:

``` r

vchart(mtcars) %>%
  v_scatter(aes(wt, mpg)) %>%
  v_range_frame() %>%
  v_theme_tufte()
```

Tufte also recommends to label data directly rather than using a legend:

``` r

subset(co2_emissions, country %in% c("China", "India", "United States")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita, color = country), lineLabel = list(visible = TRUE)) %>%
  v_range_frame(axes = "x") %>%
  v_range_frame(axes = "y", labels = ".1f") %>%
  v_specs_legend(visible = FALSE) %>%
  v_specs(padding = list(top = 20, right = 100, bottom = 20, left = 20)) %>%
  v_theme_tufte()
```

See also
[`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md)
for small multiples.

## Create a reusable theme

To give the same look to all your charts, wrap
[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md) in
a function. Here a minimal theme, with a light grid, no axis lines and a
serif font for titles:

``` r

theme_minimal <- function(vc) {
  v_theme(
    vc,
    .colorPalette = c("#3B4252", "#5E81AC", "#88C0D0", "#A3BE8C", "#EBCB8B", "#D08770", "#BF616A"),
    .primaryFontColor = "#2E3440",
    .secondaryFontColor = "#4C566A",
    .axisLabelFontColor = "#4C566A",
    fontFamily = "system-ui, -apple-system, 'Segoe UI', Roboto, sans-serif",
    component = list(
      axis = list(
        domainLine = list(visible = FALSE),
        tick = list(visible = FALSE),
        grid = list(style = list(stroke = "#E5E9F0", lineDash = list(2, 2)))
      ),
      axisX = list(grid = list(visible = FALSE)),
      title = list(
        textStyle = list(fontFamily = "Georgia, serif", fontSize = 20)
      ),
      discreteLegend = list(
        orient = "top",
        position = "start",
        item = list(shape = list(style = list(symbolType = "circle")))
      )
    ),
    markByName = list(
      bar = list(style = list(cornerRadius = 3))
    )
  )
}

chart %>%
  theme_minimal()
```

The same function can be applied to any chart:

``` r

subset(co2_emissions, country %in% c("China", "India", "United States")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita, color = country)) %>%
  v_labs(title = "CO₂ emissions per capita (tonnes)") %>%
  theme_minimal()
```

A dark theme:

``` r

theme_dark <- function(vc) {
  v_theme(
    vc,
    .colorPalette = c("#88C0D0", "#EBCB8B", "#A3BE8C", "#B48EAD", "#D08770", "#81A1C1", "#BF616A"),
    .backgroundColor = "#2E3440",
    .primaryFontColor = "#ECEFF4",
    .secondaryFontColor = "#D8DEE9",
    .tertiaryFontColor = "#D8DEE9",
    .axisLabelFontColor = "#D8DEE9",
    .axisGridColor = "#434C5E",
    .axisDomainColor = "#4C566A",
    .popupBackgroundColor = "#3B4252",
    .hoverBackgroundColor = "#434C5E",
    .dataZoomChartColor = "#4C566A",
    .sliderRailColor = "#434C5E"
  )
}

chart %>%
  theme_dark()
```

``` r

vchart(palmerpenguins::penguins) %>%
  v_scatter(aes(flipper_length_mm, body_mass_g, color = species)) %>%
  v_labs(title = "Penguin size, Palmer Station LTER") %>%
  theme_dark()
```

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_specs_datazoom() %>%
  theme_dark()
```

Themes can be combined: calling
[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md)
several times merges options, so you can start from a theme function and
adjust some options for a specific chart:

``` r

chart %>%
  theme_dark() %>%
  v_theme(.colorPalette = c("#BF616A", "#D08770", "#EBCB8B", "#A3BE8C", "#B48EAD", "#88C0D0", "#5E81AC"))
```

## Global theme

To apply a theme to all charts, for example in a report, a Quarto
document or a Shiny application, set it with option `vchartr.theme`. The
option accepts a theme function like the ones above, or a list of
arguments for
[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md):

``` r

options(vchartr.theme = theme_minimal)
```

All charts now use this theme, without calling
[`theme_minimal()`](https://ggplot2.tidyverse.org/reference/ggtheme.html):

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_labs(title = "Top electricity-generating countries")
```

``` r

vchart(eco2mix_long) %>%
  v_area(aes(date, production, fill = source), stack = TRUE) %>%
  v_labs(title = "Electricity generation in France")
```

Options set with
[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md) on
a chart take precedence over the global theme:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_theme(.backgroundColor = "#FAF7F0")
```

The global theme is applied when a chart is rendered, only the theme is
used: other options that the function may set on a chart are ignored.
Remove the global theme with:

``` r

options(vchartr.theme = NULL)
```

In a Shiny application, set the option at the top of `app.R` (or in
`global.R`) to apply the theme to all charts of the application.
