# Other charts

``` r

library(vchartr)
```

## Heatmap

Create a heatmap with
[`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md),
the `fill` aesthetic can be a continuous variable:

``` r

vchart(co2_emissions) %>%
  v_heatmap(aes(x = year, y = country, fill = co2_per_capita)) %>%
  v_specs_colors(
    range = rev(c(
      "#8C510A", "#BF812D", "#DFC27D", "#F6E8C3",
      "#C7EAE5", "#80CDC1", "#35978F", "#01665E"
    ))
  )
```

Or a discrete one:

``` r

vchart(co2_emissions) %>%
  v_heatmap(aes(x = year, y = country, fill = co2_growth_change)) %>%
  v_scale_fill_manual(c(
    Increase = "firebrick",
    Decrease = "forestgreen"
  ))
```

## Radar chart

``` r

subset(electricity_mix, country %in% c("Germany", "Canada")) %>%
  vchart() %>%
  v_radar(aes(source, generation, color = country))
```

Axes of radar charts can be customized with scales functions, `x` being
the angle axis and `y` the radius axis:

``` r

subset(electricity_mix, country == "Germany") %>%
  vchart() %>%
  v_radar(aes(source, generation), area = list(visible = FALSE)) %>%
  v_scale_y_continuous(
    min = 0,
    max = 200,
    grid = list(smooth = FALSE),
    domainLine = list(visible = FALSE)
  ) %>%
  v_scale_x_discrete(
    label = list(space = 20),
    domainLine = list(visible = FALSE)
  )
```

## Waterfall chart

A waterfall chart shows how an initial value is affected by a series of
positive or negative values:

``` r

data.frame(
  desc = c(
    "Starting Cash", "Sales", "Refunds", "Payouts",
    "Court Losses", "Court Wins", "Contracts", "End Cash"
  ),
  amount = c(2000, 3400, -1100, -100, -6600, 3800, 1400, 2800)
) %>%
  vchart() %>%
  v_waterfall(aes(x = desc, y = amount))
```

Use the `total` aesthetic to mark bars representing a total:

``` r

data.frame(
  x = c("Feb.4", "Feb.11", "Feb.20", "Feb.25", "Mar.4", "Mar.11", "Mar.19", "total"),
  total = c(TRUE, NA, NA, NA, NA, NA, NA, TRUE),
  y = c(45, -5, 2, -2, 2, 2, -2, NA)
) %>%
  vchart() %>%
  v_waterfall(
    aes(x = x, y = y, total = total),
    stackLabel = list(
      valueType = "absolute",
      formatMethod = JS("text => text + '%'")
    )
  )
```

## Wordcloud

``` r

vchart(top_cran_downloads) %>%
  v_wordcloud(
    aes(word = package, count = count, color = package),
    wordCloudConfig = list(
      zoomToFit = list(enlarge = TRUE, fontSizeLimitMax = 30)
    )
  )
```

## Gauge

[`v_gauge()`](https://dreamrs.github.io/vchartr/reference/v_gauge.md)
creates a dedicated gauge chart, it can’t be combined with other layers:

``` r

vchart() %>%
  v_gauge(aes("Completion", 0.8)) %>%
  v_scale_y_continuous(labels = ".0%")
```

``` r

vchart() %>%
  v_gauge(
    aes("Completion", 0.8),
    gauge = list(
      type = "circularProgress",
      cornerRadius = 20,
      progress = list(style = list(fill = "forestgreen")),
      track = list(style = list(fill = "#BCBDBC"))
    ),
    pointer = list(style = list(fill = "#2F2E2F"))
  )
```

## Progress

[`v_progress()`](https://dreamrs.github.io/vchartr/reference/v_progress.md)
creates a dedicated chart with linear progress bars:

``` r

data.frame(
  x = c(0.4, 0.3, 0.8, 0.6),
  y = paste("Course", 1:4)
) %>%
  vchart() %>%
  v_progress(aes(x, y), cornerRadius = 20, bandWidth = 30) %>%
  v_scale_y_discrete(
    label = list(visible = TRUE),
    domainLine = list(visible = FALSE)
  )
```
