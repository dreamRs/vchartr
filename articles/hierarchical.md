# Hierarchical data

``` r

library(vchartr)
```

Treemaps, sunburst and circle packing charts represent hierarchical
data. Levels of the hierarchy are defined with aesthetics `lvl1`,
`lvl2`, `lvl3`, … and the size of each element with `value`. Values are
summed for parent levels.

We use the `countries_gdp` dataset, with the GDP of countries grouped by
region and subregion:

``` r

head(countries_gdp)
#>   REGION_UN        SUBREGION                       ADMIN   GDP_MD
#> 1   Oceania        Melanesia                        Fiji     5496
#> 2    Africa   Eastern Africa United Republic of Tanzania    63177
#> 3    Africa  Northern Africa              Western Sahara      907
#> 4  Americas Northern America                      Canada  1736425
#> 5  Americas Northern America    United States of America 21433226
#> 6      Asia     Central Asia                  Kazakhstan   181665
```

## Treemap

``` r

vchart(countries_gdp) %>%
  v_treemap(aes(lvl1 = REGION_UN, lvl2 = ADMIN, value = GDP_MD))
```

By default, clicking on an element allows to drill down in the hierarchy
(`drill = TRUE`). Display labels and parent levels:

``` r

vchart(countries_gdp) %>%
  v_treemap(
    aes(lvl1 = REGION_UN, lvl2 = ADMIN, value = GDP_MD),
    label = list(visible = TRUE),
    nonLeaf = list(visible = TRUE),
    nonLeafLabel = list(visible = TRUE, position = "top")
  )
```

With a single level, use `x` and `y` aesthetics:

``` r

vchart(top_cran_downloads) %>%
  v_treemap(
    aes(package, count),
    label = list(visible = TRUE)
  )
```

## Sunburst

``` r

vchart(countries_gdp) %>%
  v_sunburst(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD),
    gap = 10,
    labelAutoVisible = list(enable = TRUE),
    labelLayout = list(align = "center", rotate = "radial")
  )
```

Customize the layout of each level and the tooltip:

``` r

vchart(countries_gdp) %>%
  v_sunburst(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD),
    gap = 0,
    innerRadius = c(0, 0.4, 0.8),
    outerRadius = c(0.3, 0.7, 0.85),
    labelAutoVisible = list(enable = TRUE, circumference = 1),
    labelLayout = list(
      list(align = "center", rotate = "tangential", offset = 0),
      NULL,
      list(align = "start", rotate = "radial", offset = 15)
    )
  ) %>%
  v_specs_tooltip(
    mark = list(
      title = list(
        value = JS("val => val?.datum?.map(data => data.name).join(' / ')")
      )
    )
  ) %>%
  v_specs(padding = 70)
```

## Circle packing

``` r

vchart(countries_gdp) %>%
  v_circlepacking(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD)
  )
```

Add a root level with `use_root` and choose colors for the first level:

``` r

vchart(countries_gdp) %>%
  v_circlepacking(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD),
    use_root = "World"
  ) %>%
  v_scale_color_manual(c(
    World = "#D8DEE9",
    Oceania = "#E6AB02",
    Africa = "#1B9E77",
    Americas = "#D95F02",
    Asia = "#E7298A",
    Europe = "#66A61E",
    Antarctica = "#7570B3"
  ))
```

With a single level, circle packing displays a bubble chart. Here labels
are only displayed for the largest values:

``` r

vchart(countries_gdp) %>%
  v_circlepacking(
    aes(ADMIN, GDP_MD),
    label_visible = JS("d => d.value > 261921;")
  )
```

## Evolution over time

Hierarchical charts support the `player` aesthetic to animate data over
time, see the [animation
article](https://dreamrs.github.io/vchartr/articles/player-select.md).
