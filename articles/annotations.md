# Annotations

``` r

library(vchartr)
```

Add reference lines, segments, rectangles and polygons to highlight
parts of a chart. Positions use the same units as the data: numbers,
categories or dates.

## Lines

Add vertical lines with
[`v_mark_vline()`](https://dreamrs.github.io/vchartr/reference/mark-line.md)
and horizontal lines with
[`v_mark_hline()`](https://dreamrs.github.io/vchartr/reference/mark-line.md):

``` r

vchart(cars) %>%
  v_scatter(aes(speed, dist)) %>%
  v_mark_vline(x = mean(cars$speed), .label.text = "Mean speed") %>%
  v_mark_hline(y = mean(cars$dist), .label.text = "Mean distance")
```

Several lines can be added at once, and on discrete axes:

``` r

vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_mark_vline(
    x = c("June", "September"),
    .label.text = c("Summer start", "Summer end")
  )
```

On a date axis:

``` r

vchart(temperatures) %>%
  v_line(aes(date, average)) %>%
  v_mark_vline(
    x = as.Date("2024-06-20"),
    .label.text = "Summer solstice",
    .line.style.stroke = "firebrick",
    .line.style.lineDash = 0
  )
```

## Segments

``` r

vchart(temperatures) %>%
  v_line(aes(date, average)) %>%
  v_mark_segment(
    x = as.Date("2024-04-01"), xend = as.Date("2024-07-01"),
    y = 12, yend = 24,
    .line.style.lineDash = 0,
    .line.style.stroke = "firebrick",
    .label.text = "Spring warming"
  )
```

## Rectangles

[`v_mark_rect()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
draws a rectangle, use `NULL` for a side to reach the limit of the
chart:

``` r

vchart(temperatures) %>%
  v_line(aes(date, average)) %>%
  v_mark_rect(
    xmin = as.Date("2024-06-20"),
    xmax = as.Date("2024-09-22"),
    .label.text = "Summer"
  ) %>%
  v_mark_rect(
    xmin = as.Date("2024-12-21"),
    .area.style.fill = "#88C0D0",
    .label.text = "Winter"
  )
```

Positions can also be relative to the chart area:

``` r

vchart(cars) %>%
  v_scatter(aes(speed, dist)) %>%
  v_mark_rect(
    xmin = "50%", xmax = "100%",
    ymin = "50%", ymax = "100%"
  )
```

## Polygons

``` r

vchart(cars) %>%
  v_scatter(aes(speed, dist)) %>%
  v_mark_polygon(
    coords = list(
      x = c(7, 22, 15),
      y = c(10, 50, 80)
    ),
    .area.style.fill = "#A3BE8C",
    .label.text = "Area of interest"
  )
```

## Custom marks

[`v_specs_custom_mark()`](https://dreamrs.github.io/vchartr/reference/v_specs_custom_mark.md)
adds any graphic element, for example a text depending on data. Here the
year is displayed in the background of an animated chart:

``` r

world_electricity %>%
  subset(type == "detail") %>%
  vchart() %>%
  v_bar(
    aes(source, generation, player = year),
    direction = "horizontal",
    data_id = "mydata"
  ) %>%
  v_specs_custom_mark(
    type = "text",
    dataId = "mydata",
    style = list(
      textBaseline = "bottom",
      fontSize = 60,
      textAlign = "right",
      fontWeight = 700,
      text = JS("datum => datum.player"),
      x = JS("(datum, ctx) => ctx.vchart.getChart().getCanvasRect().width - 50"),
      y = JS("(datum, ctx) => ctx.vchart.getChart().getCanvasRect().height - 150"),
      fill = "grey",
      fillOpacity = 0.5
    )
  )
```
