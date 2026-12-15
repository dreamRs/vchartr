# Maps

Maps are created with
[`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md) from an
`sf` object. Packages {sf} and {geojsonio} are required.

``` r

library(vchartr)
library(sf)
#> Linking to GEOS 3.14.1, GDAL 3.12.2, PROJ 9.7.1; sf_use_s2() is TRUE
```

The `co2_world` dataset contains countries polygons with their CO₂
emissions:

``` r

co2_world
#> Simple feature collection with 172 features and 4 fields
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: -180 ymin: -90 xmax: 180 ymax: 83.64513
#> Geodetic CRS:  WGS 84
#> First 10 features:
#>    iso_code                 name     co2 co2_per_capita
#> 1       AFG          Afghanistan  12.148          0.295
#> 2       AGO               Angola  16.070          0.452
#> 3       ALB              Albania   4.955          1.743
#> 4       ARE United Arab Emirates 243.895         25.833
#> 5       ARG            Argentina 192.864          4.238
#> 6       ARM              Armenia   6.408          2.305
#> 7       AUS            Australia 392.279         14.985
#> 8       AUT              Austria  61.488          6.878
#> 9       AZE           Azerbaijan  38.063          3.675
#> 10      BDI              Burundi   0.798          0.062
#>                          geometry
#> 1  MULTIPOLYGON (((66.51861 37...
#> 2  MULTIPOLYGON (((12.99552 -4...
#> 3  MULTIPOLYGON (((21.02004 40...
#> 4  MULTIPOLYGON (((51.57952 24...
#> 5  MULTIPOLYGON (((-68.63401 -...
#> 6  MULTIPOLYGON (((46.50572 38...
#> 7  MULTIPOLYGON (((147.6893 -4...
#> 8  MULTIPOLYGON (((16.97967 48...
#> 9  MULTIPOLYGON (((46.40495 41...
#> 10 MULTIPOLYGON (((30.46967 -2...
```

## Basic map

``` r

vmap(co2_world)
#> sf/sfc/sfg class detected; using type="auto"
#> Loading required namespace: stringi
```

## Choropleth map

Use `name` aesthetic to identify areas, and `fill` aesthetic to color
them:

``` r

vmap(co2_world, aes(name = name, fill = co2_per_capita))
#> sf/sfc/sfg class detected; using type="auto"
```

## Projection and colors

Change the projection with `projection`, and colors with
[`v_specs_colors()`](https://dreamrs.github.io/vchartr/reference/v_specs_colors.md):

``` r

vmap(
  co2_world,
  aes(name = name, fill = co2_per_capita),
  projection = "equalEarth"
) %>%
  v_specs_colors(
    range = c(
      "#FFFFE5", "#FFF7BC", "#FEE391",
      "#FEC44F", "#FE9929", "#EC7014",
      "#CC4C02", "#993404", "#662506"
    )
  ) %>%
  v_specs_legend(
    orient = "bottom",
    type = "color",
    field = "fill"
  ) %>%
  v_labs(title = "CO₂ emissions per capita (tonnes)")
#> sf/sfc/sfg class detected; using type="auto"
```

## Discrete data

The `fill` aesthetic can also be a discrete variable:

``` r

vmap(
  co2_world[!is.na(co2_world$co2_per_capita), ],
  aes(
    name = name,
    fill = ifelse(co2_per_capita >= 2.3, "Above", "Under")
  )
) %>%
  v_specs(
    area = list(
      style = list(stroke = "#FFFFFF")
    )
  )
#> sf/sfc/sfg class detected; using type="auto"
```
