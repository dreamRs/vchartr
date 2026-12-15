# Animation and filters

``` r

library(vchartr)
```

Two aesthetics allow to display several subsets of data in the same
chart:

- `player`: adds a player to animate the chart over the values of a
  variable (for example over time).
- `select`: adds a dropdown menu to choose the subset of data to
  display.

## Player

Use the `player` aesthetic to animate a chart:

``` r

world_electricity %>%
  subset(type == "detail") %>%
  vchart() %>%
  v_bar(aes(source, generation, player = year))
```

Player options can be modified with
[`v_specs_player()`](https://dreamrs.github.io/vchartr/reference/v_specs_player.md),
for example to start automatically and loop:

``` r

world_electricity %>%
  subset(type == "detail") %>%
  vchart() %>%
  v_bar(aes(source, generation, player = year), direction = "horizontal") %>%
  v_specs_player(
    auto = TRUE,
    loop = TRUE,
    interval = 1000,
    position = "start",
    orient = "bottom"
  )
```

The player works with most chart types, for example a pie chart:

``` r

world_electricity %>%
  subset(type == "total") %>%
  vchart() %>%
  v_pie(aes(source, generation, player = year))
```

Or a treemap:

``` r

subset(co2_emissions, year >= 2015) %>%
  vchart() %>%
  v_treemap(
    aes(country, co2, player = year),
    label = list(visible = TRUE)
  )
```

Add the current value of the player in the chart with a custom mark, see
[Annotations](https://dreamrs.github.io/vchartr/articles/annotations.html#custom-marks).

## Select menu

Use the `select` aesthetic to add a dropdown menu above the chart:

``` r

vchart(electricity_mix) %>%
  v_bar(aes(source, generation, select = country))
```

``` r

subset(co2_emissions, country %in% c("China", "India", "United States")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita, select = country))
```

The `select` aesthetic is supported in bar, line, area, scatter, pie,
radar, heatmap and waterfall charts.
