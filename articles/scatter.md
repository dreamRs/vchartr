# Scatter plots

``` r

library(vchartr)
library(palmerpenguins)
#> 
#> Attaching package: 'palmerpenguins'
#> The following objects are masked from 'package:datasets':
#> 
#>     penguins, penguins_raw
```

## Scatter chart

Create a scatter plot with
[`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md),
`color` and `shape` aesthetics can be used to differentiate groups:

``` r

vchart(penguins, height = 600) %>% 
  v_scatter(
    aes(
      x = flipper_length_mm,
      y = body_mass_g,
      color = species, 
      shape = species
    )
  ) %>%
  v_scale_x_continuous(
    name = "Flipper length (mm)"
  ) %>% 
  v_scale_y_continuous(
    name = "Body mass (g)"
  ) %>% 
  v_labs(
    title = "Penguin size, Palmer Station LTER",
    subtitle = "Flipper length and body mass for Adelie, Chinstrap and Gentoo Penguins"
  ) %>% 
  v_specs_legend(
    orient = "top",
    position = "start",
    layout = "vertical",
    layoutType = "absolute",
    left = 50,
    top = 80,
    title = list(
      visible = TRUE,
      text = "Penguin species"
    )
  )
```

## Scatter with smooth line

``` r

vchart(penguins, height = 600) %>% 
  v_scatter(
    aes(
      x = bill_length_mm,
      y = bill_depth_mm,
      color = species, 
      shape = species
    )
  ) %>%
  v_smooth(
    aes(
      x = bill_length_mm,
      y = bill_depth_mm,
      color = species
    ),
    method = "lm",
    se = FALSE
  ) %>% 
  v_scale_x_continuous(
    name = "Bill length (mm)"
  ) %>% 
  v_scale_y_continuous(
    name = "Bill depth (mm)"
  ) %>% 
  v_labs(
    title = "Penguin bill dimensions",
    subtitle = "Bill length and depth for Adelie, Chinstrap and Gentoo Penguins at Palmer Station LTER"
  ) %>% 
  v_specs_legend(
    orient = "top",
    position = "start",
    layout = "vertical",
    layoutType = "absolute",
    right = 0,
    bottom = 40,
    title = list(
      visible = TRUE,
      text = "Penguin species"
    )
  )
#> `geom_smooth()` using formula = 'y ~ x'
#> Warning: Removed 2 rows containing non-finite outside the scale range
#> (`stat_smooth()`).
```

## Continuous color

When `color` aesthetic is a numeric variable, a gradient is used,
customize it with
[`v_scale_colour_gradient()`](https://dreamrs.github.io/vchartr/reference/scale-gradient.md):

``` r

vchart(penguins) %>%
  v_scatter(aes(bill_length_mm, bill_depth_mm, color = body_mass_g)) %>%
  v_scale_colour_gradient(
    name = "Body mass (g)",
    low = "#FEE391",
    high = "#993404"
  )
```

## Bubble chart

Use `size` aesthetic to map a variable to the size of points, and
[`v_scale_size()`](https://dreamrs.github.io/vchartr/reference/v_scale_size.md)
to control the range of sizes:

``` r

subset(co2_emissions, year == 2022) %>%
  vchart() %>%
  v_scatter(
    aes(co2_per_capita, co2_per_gdp, size = co2),
    point = list(style = list(fillOpacity = 0.7))
  ) %>%
  v_scale_size(range = c(10, 60), name = "Total CO₂") %>%
  v_scale_x_continuous(name = "CO₂ per capita (tonnes)") %>%
  v_scale_y_continuous(name = "CO₂ per GDP (kg per $)", labels = ".2f")
```

## Points style

Customize points with the `point` argument:

``` r

vchart(penguins) %>%
  v_scatter(
    aes(flipper_length_mm, body_mass_g),
    point = list(
      style = list(
        size = 6,
        fill = "#88C0D0",
        stroke = "#2E3440",
        lineWidth = 1,
        symbolType = "diamond"
      )
    )
  )
```

## See also

- [Distributions](https://dreamrs.github.io/vchartr/articles/distribution.md)
  for jittered points and smoothed lines.
- [Large
  datasets](https://dreamrs.github.io/vchartr/articles/large-data.md) to
  display many points.
