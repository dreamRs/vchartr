# Titles, labels and tooltips

``` r

library(vchartr)
```

## Titles

Add a title and a subtitle to the chart, and titles to axes, with
[`v_labs()`](https://dreamrs.github.io/vchartr/reference/v_labs.md):

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_labs(
    title = "Top electricity-generating countries",
    subtitle = "Data for 2023, source: Our World In Data",
    x = "Country",
    y = "Generation (TWh)"
  )
```

Title options (position, style, …) can be modified with
[`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md):

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_labs(title = "Top electricity-generating countries") %>%
  v_specs(
    title = list(
      align = "center",
      textStyle = list(fontSize = 20, fill = "#5E81AC")
    )
  )
```

## Data labels

Display values on the chart with the `label` option of layers:

``` r

vchart(top_generation) %>%
  v_bar(
    aes(country, electricity_generation),
    label = list(visible = TRUE, position = "outside")
  )
```

Format labels with a JavaScript function:

``` r

vchart(top_generation) %>%
  v_bar(
    aes(country, electricity_generation),
    direction = "horizontal",
    label = list(
      visible = TRUE,
      position = "inside-right",
      formatMethod = JS("(value, datum) => Math.round(datum.y).toLocaleString() + ' TWh'"),
      style = list(fill = "#FFF")
    )
  )
```

On line charts, labels can be displayed at the end of lines:

``` r

subset(co2_emissions, country %in% c("China", "United States", "India")) %>%
  vchart() %>%
  v_line(aes(year, co2, color = country), lineLabel = list(visible = TRUE)) %>%
  v_specs_legend(visible = FALSE) %>%
  v_scale_x_continuous(expand = list(max = 0.15))
```

## Tooltips

### Format values

Values in tooltip are rounded by default. Use `labels_tooltip` in scales
functions to format them:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(date_labels_tooltip = "MMMM YYYY") %>%
  v_scale_y_continuous(labels_tooltip = format_num_d3(",.0f", suffix = " GWh"))
```

### Tooltip options

VChart has two kinds of tooltips: `mark` when hovering an element (a
bar, a point), and `dimension` when hovering an axis value (for example
on line charts). Modify them with
[`v_specs_tooltip()`](https://dreamrs.github.io/vchartr/reference/v_specs_tooltip.md):

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_specs_tooltip(
    mark = list(
      title = list(value = JS("datum => datum.x")),
      content = list(
        list(
          key = "Generation",
          value = JS("datum => Math.round(datum.y) + ' TWh'")
        )
      )
    )
  )
```

Hide the tooltip:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_specs_tooltip(visible = FALSE)
```

## Crosshair

A crosshair highlights the value hovered on axes:

``` r

vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_specs_crosshair(
    xField = list(
      visible = TRUE,
      line = list(type = "rect"),
      label = list(visible = TRUE)
    ),
    yField = list(
      visible = TRUE,
      line = list(style = list(lineWidth = 1, stroke = "#000", lineDash = c(2, 2))),
      label = list(visible = TRUE)
    )
  )
```

## Indicator

Display a value in the center of a donut chart when hovering a slice:

``` r

subset(electricity_mix, country == "France") %>%
  vchart() %>%
  v_pie(
    aes(x = source, y = generation),
    outerRadius = 0.8,
    innerRadius = 0.5,
    padAngle = 0.6
  ) %>%
  v_specs_tooltip(visible = FALSE) %>%
  v_specs_indicator(
    visible = TRUE,
    trigger = "hover",
    limitRatio = 0.5,
    title = list(
      visible = TRUE,
      autoFit = TRUE,
      style = list(
        fontWeight = "bolder",
        fill = "#888",
        text = JS("datum => datum !== null ? datum.x : ''")
      )
    ),
    content = list(
      list(
        visible = TRUE,
        autoFit = TRUE,
        style = list(
          fontWeight = "bolder",
          fill = "#000",
          text = JS("datum => datum !== null ? Math.round(datum.y) + ' TWh' : ''")
        )
      )
    )
  )
```
