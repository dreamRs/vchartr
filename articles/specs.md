# Using VChart options

``` r

library(vchartr)
```

{vchartr} functions generate a specification (a list of options) for the
JavaScript library [VChart](https://www.visactor.io/vchart). All the
options described in the [VChart
documentation](https://www.visactor.io/vchart/option/commonChart) can be
used from R.

## Options of a layer

Arguments passed through `...` in layers functions are added to the
serie. For example, see [options for bar
series](https://www.visactor.io/vchart/option/barChart#bar):

``` r

vchart(top_generation) %>%
  v_bar(
    aes(country, electricity_generation),
    bar = list(
      style = list(
        cornerRadius = 8,
        fill = "#5E81AC"
      ),
      state = list(
        hover = list(fill = "#BF616A")
      )
    ),
    barWidth = 20
  )
```

## Chart options

[`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md)
sets options at the chart level:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_specs(
    padding = list(top = 40, right = 40),
    background = "#ECEFF4",
    animation = FALSE
  )
```

To modify a specific serie, use its ID with `serie_id`. IDs can be set
when adding a layer:

``` r

vchart(meteo_paris) %>%
  v_bar(aes(month, precipitation), serie_id = "rain") %>%
  v_line(aes(month, temperature_avg), serie_id = "temp") %>%
  v_specs(
    serie_id = "temp",
    line = list(style = list(stroke = "firebrick", lineWidth = 3))
  )
```

## JavaScript functions

Many options accept a JavaScript function, use
[`JS()`](https://dreamrs.github.io/vchartr/reference/JS.md) to pass one,
for example to style elements according to data:

``` r

subset(co2_emissions, country == "China") %>%
  vchart() %>%
  v_bar(
    aes(year, co2_growth_prct),
    bar = list(
      style = list(
        fill = JS("datum => datum.y <= 0 ? 'forestgreen' : 'firebrick'")
      )
    )
  ) %>%
  v_labs(title = "Annual CO₂ emissions growth in China (%)")
```

In functions, data is available with the names of aesthetics (`x`, `y`,
`fill`, …).

## Specification from scratch

[`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md) also
accepts a list of options to create any chart from the VChart
documentation. Here a funnel chart, translated from a JavaScript
example:

``` r

vchart(
  type = "funnel",
  data = list(
    list(
      id = "funnel",
      values = data.frame(
        name = c("Visits", "Sign-ups", "Trials", "Purchases"),
        value = c(5000, 2400, 1000, 250)
      )
    )
  ),
  categoryField = "name",
  valueField = "value",
  isTransform = TRUE,
  label = list(visible = TRUE)
)
```

Data frames are converted to arrays of objects (one object per row), as
expected by VChart.
