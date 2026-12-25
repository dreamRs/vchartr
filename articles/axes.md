# Axes and scales

``` r

library(vchartr)
```

When adding a layer to a chart, an appropriate scale is chosen for each
axis according to the type of the variables. Scales can be modified with
`v_scale_*()` functions, named after the aesthetic and the type of data:

| Data | x-axis | y-axis |
|----|----|----|
| Numeric | [`v_scale_x_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md), [`v_scale_x_log()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md) | [`v_scale_y_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md), [`v_scale_y_log()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md) |
| Character / factor | [`v_scale_x_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-discrete.md) | [`v_scale_y_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-discrete.md) |
| Date | [`v_scale_x_date()`](https://dreamrs.github.io/vchartr/reference/scale-date.md) | [`v_scale_y_date()`](https://dreamrs.github.io/vchartr/reference/scale-date.md) |
| POSIXct | [`v_scale_x_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md) | [`v_scale_y_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md) |

## Continuous scales

### Title

Add a title to an axis with `name`:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(name = "Electricity generation (TWh)")
```

### Breaks

Specify the number of breaks, or their positions:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(breaks = c(0, 2500, 5000, 7500, 10000))
```

### Limits

Set the minimum and maximum values of the axis with `min` and `max`, and
choose whether the axis starts at zero with `zero`:

``` r

vchart(palmerpenguins::penguins) %>%
  v_scatter(aes(flipper_length_mm, body_mass_g)) %>%
  v_scale_x_continuous(min = 150, max = 250) %>%
  v_scale_y_continuous(zero = TRUE)
```

### Labels

Format labels with a [d3-format](https://d3js.org/d3-format) specifier:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(labels = "~s")
```

Use
[`format_num_d3()`](https://dreamrs.github.io/vchartr/reference/format_num_d3.md)
for more options, like a prefix, a suffix or a locale:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(
    labels = format_num_d3(",", suffix = " TWh", locale = "fr-FR")
  )
```

Common formats:

| Specifier | Value   | Result     |
|-----------|---------|------------|
| `","`     | 1234567 | 1,234,567  |
| `".1f"`   | 3.14159 | 3.1        |
| `".0%"`   | 0.256   | 26%        |
| `"~s"`    | 1234567 | 1.23457M   |
| `"$,.2f"` | 1234.5  | \$1,234.50 |

Labels in tooltip can be formatted separately with `labels_tooltip`:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_scale_y_continuous(
    labels = "~s",
    labels_tooltip = format_num_d3(",.0f", suffix = " TWh")
  )
```

### Logarithmic scale

``` r

subset(co2_emissions, year == 2022) %>%
  vchart() %>%
  v_scatter(aes(co2_per_capita, co2)) %>%
  v_scale_y_log(name = "Total CO₂ (log scale)") %>%
  v_scale_x_continuous(name = "CO₂ per capita")
```

## Discrete scales

``` r

vchart(meteo_paris) %>%
  v_bar(aes(month, precipitation)) %>%
  v_scale_x_discrete(
    name = "Month",
    label = list(autoRotate = TRUE, autoRotateAngle = c(0, 45))
  )
```

## Date scales

By default, ticks on date axes are placed on round calendar dates (start
of days, weeks, months, years, …), according to the range displayed.
They are updated when zooming:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_specs_datazoom()
```

### Breaks

Specify the number of breaks, an interval or the dates to use:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(date_breaks = "2 years")
```

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(
    date_breaks = as.Date(c("2015-01-01", "2020-01-01", "2024-01-01"))
  )
```

### Labels

Dates are formatted with
[dayjs](https://day.js.org/docs/en/display/format), common tokens are:

| Token                 | Output             |
|-----------------------|--------------------|
| `YYYY` / `YY`         | 2024 / 24          |
| `MMMM` / `MMM` / `MM` | January / Jan / 01 |
| `DD` / `D`            | 05 / 5             |
| `dddd` / `ddd`        | Monday / Mon       |
| `HH:mm:ss`            | 14:05:09           |

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(
    date_labels = "MMM YYYY",
    date_labels_tooltip = "MMMM YYYY"
  )
```

In charts with categories like
[`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md), there
is one category by date, in chronological order:

``` r

data.frame(day = as.Date("2024-01-01") + c(0, 1, 2, 5, 6), value = c(3, 5, 2, 6, 4)) %>%
  vchart() %>%
  v_bar(aes(day, value)) %>%
  v_scale_x_date(date_labels = "ddd D MMM")
```

Use `v_scale_x_date(type = "linear")` to have a time axis, where missing
dates are visible.

Use
[`format_date_dayjs()`](https://dreamrs.github.io/vchartr/reference/format-date.md)
to use a locale:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(
    date_labels = format_date_dayjs("MMMM YY", locale = "fr")
  )
```

### Date-time and timezones

For `POSIXct` variables, the timezone of the data is used to format
labels, it can be changed with `tz`:

``` r

dat <- data.frame(
  time = as.POSIXct("2024-06-01", tz = "Europe/Paris") + 3600 * 0:47,
  value = cumsum(rnorm(48))
)
vchart(dat) %>%
  v_line(aes(time, value)) %>%
  v_scale_x_datetime(
    date_labels = "ddd HH:mm",
    tz = "America/New_York"
  )
```

## Secondary axis

Use a different axis for each serie by setting `seriesId` in scales
functions:

``` r

vchart(meteo_paris) %>%
  v_bar(
    aes(month, precipitation),
    serie_id = "precipitation",
    name = "Precipitation (mm)"
  ) %>%
  v_line(
    aes(month, temperature_avg),
    serie_id = "temperature",
    name = "Average temperature (°C)"
  ) %>%
  v_scale_y_continuous(
    seriesId = "precipitation",
    name = "Precipitation (mm)"
  ) %>%
  v_scale_y_continuous(
    seriesId = "temperature",
    name = "Average temperature (°C)",
    position = "right"
  )
```

## Low-level axes options

[`v_specs_axes()`](https://dreamrs.github.io/vchartr/reference/v_specs_axes.md)
gives access to all VChart options for an axis (domain line, ticks,
grid, labels, …), see the [VChart
documentation](https://www.visactor.io/vchart/option/barChart#axes):

``` r

vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_specs_axes(
    position = "left",
    title = list(visible = TRUE, text = "Temperature", position = "start"),
    label = list(formatMethod = JS("val => `${val}°C`")),
    domainLine = list(visible = TRUE, style = list(stroke = "#000")),
    tick = list(visible = TRUE, tickSize = 6, style = list(stroke = "#000")),
    grid = list(visible = TRUE, style = list(lineDash = list(4, 4)))
  ) %>%
  v_specs_axes(
    position = "bottom",
    domainLine = list(visible = TRUE, style = list(stroke = "#000")),
    tick = list(visible = TRUE, tickSize = 6, style = list(stroke = "#000")),
    grid = list(visible = FALSE)
  )
```

Hide an axis with `visible = FALSE`:

``` r

vchart(top_generation) %>%
  v_bar(
    aes(country, electricity_generation),
    label = list(visible = TRUE)
  ) %>%
  v_specs_axes(position = "left", visible = FALSE)
```
