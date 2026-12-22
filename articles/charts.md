# Gallery

``` r

library(vchartr)
data("penguins", package = "palmerpenguins")
```

An overview of all chart types available in {vchartr}. Each section
links to an article with more examples.

## Basic charts

### Bar chart

Create bar charts with
[`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md), see
[Bar charts](https://dreamrs.github.io/vchartr/articles/bar.md):

``` r

electricity_mix %>%
  subset(country %in% c("France", "South Korea")) %>%
  vchart() %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_scale_color_manual(c(
    "oil" = "#80549f",
    "coal" = "#a68832",
    "solar" = "#d66b0d",
    "gas" = "#f20809",
    "wind" = "#72cbb7",
    "hydro" = "#2672b0",
    "nuclear" = "#e4a701"
  ))
```

### Line chart

Create line charts with
[`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md), see
[Line and area
charts](https://dreamrs.github.io/vchartr/articles/line.md):

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_specs_datazoom()
```

### Range bar chart

``` r

vchart(meteo_paris) %>%
  v_bar(aes(month, ymin = temperature_min, ymax = temperature_max))
```

### Area chart

Create area charts with
[`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md):

``` r

vchart(eco2mix_long) %>%
  v_area(aes(date, production, fill = source), stack = TRUE) %>%
  v_scale_y_continuous(min = -2000)
```

Create area range charts with
[`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md) and
`ymin` / `ymax` aesthetics:

``` r

vchart(temperatures, aes(date)) %>%
  v_area(aes(ymin = low, ymax = high))
```

### Scatter chart

Create scatter charts with
[`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md),
see [Scatter
plots](https://dreamrs.github.io/vchartr/articles/scatter.md):

``` r

vchart(penguins) %>%
  v_scatter(aes(x = flipper_length_mm, y = body_mass_g, color = species))
```

### Pie chart

Create pie or donut charts with
[`v_pie()`](https://dreamrs.github.io/vchartr/reference/v_pie.md), see
[Pie and donut
charts](https://dreamrs.github.io/vchartr/articles/pie.md):

``` r

subset(world_electricity, year == 2023 & type == "total") %>%
  vchart() %>%
  v_pie(aes(x = source, y = generation))
```

## Distributions

See
[Distributions](https://dreamrs.github.io/vchartr/articles/distribution.md).

### Histogram

``` r

vchart(penguins) %>%
  v_hist(aes(flipper_length_mm, fill = species), stack = TRUE)
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

### Boxplot

``` r

vchart(penguins) %>%
  v_boxplot(aes(x = species, y = body_mass_g))
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
#> Removed 2 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
```

### Jittered points

``` r

vchart(penguins) %>%
  v_jitter(aes(species, bill_length_mm))
```

### Smoothed lines

``` r

vchart(penguins) %>%
  v_smooth(aes(x = flipper_length_mm, y = body_mass_g, color = species))
#> `geom_smooth()` using method = 'loess' and formula = 'y ~ x'
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_smooth()`).
```

## Hierarchical data

See [Hierarchical
data](https://dreamrs.github.io/vchartr/articles/hierarchical.md).

### Treemap

``` r

vchart(countries_gdp) %>%
  v_treemap(
    aes(lvl1 = REGION_UN, lvl2 = ADMIN, value = GDP_MD),
    label = list(visible = TRUE),
    nonLeaf = list(visible = TRUE),
    nonLeafLabel = list(visible = TRUE, position = "top")
  )
```

### Sunburst

``` r

vchart(countries_gdp) %>%
  v_sunburst(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD),
    gap = 10,
    labelAutoVisible = list(enable = TRUE),
    labelLayout = list(align = "center", rotate = "radial")
  )
```

### Circle packing

``` r

vchart(countries_gdp) %>%
  v_circlepacking(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD)
  )
```

## Flows and sets

See [Flows and
sets](https://dreamrs.github.io/vchartr/articles/flows.md).

### Sankey chart

``` r

vchart(energy_sankey) %>%
  v_sankey(aes(target, source, value = value))
```

### Venn diagram

``` r

data.frame(
  sets = c("A", "B", "C", "A,B", "A,C", "B,C", "A,B,C"),
  value = c(8, 10, 12, 4, 4, 4, 2)
) %>%
  vchart() %>%
  v_venn(aes(sets = sets, value = value))
```

## Other charts

See [Other
charts](https://dreamrs.github.io/vchartr/articles/other-charts.md).

### Heatmap

``` r

vchart(co2_emissions) %>%
  v_heatmap(aes(x = year, y = country, fill = co2_per_capita))
```

### Radar chart

``` r

subset(electricity_mix, country %in% c("Germany", "Canada")) %>%
  vchart() %>%
  v_radar(aes(source, generation, color = country))
```

### Waterfall chart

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

### Wordcloud

``` r

vchart(top_cran_downloads) %>%
  v_wordcloud(aes(word = package, count = count, color = package))
```

### Gauge

``` r

vchart() %>%
  v_gauge(aes("Completion", 0.8)) %>%
  v_scale_y_continuous(labels = ".0%")
```

### Progress

``` r

vchart() %>%
  v_progress(aes(0.85, "Progress"))
```

### Funnel

``` r

data.frame(
  step = c("Visits", "Product page", "Add to cart", "Checkout", "Purchase"),
  users = c(12000, 7400, 3100, 1800, 1250)
) %>%
  vchart() %>%
  v_funnel(aes(step, users))
```

### Rose chart

``` r

vchart(meteo_paris) %>%
  v_rose(aes(month, precipitation))
```

### Liquid

``` r

vchart() %>%
  v_liquid(aes(y = 0.65))
```

## Maps

Create maps from `sf` objects with
[`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md), see
[Maps](https://dreamrs.github.io/vchartr/articles/maps.md).
