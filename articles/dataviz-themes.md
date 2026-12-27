# Dataviz themes

``` r

library(vchartr)
```

vchartr includes ready to use themes inspired by well-known
publications, authors and tools:

| Function | Inspired by | Main features |
|----|----|----|
| [`v_theme_economist()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | *The Economist* | Values on the right, red mark in the corner |
| [`v_theme_ft()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | *Financial Times* | Salmon background, serif title |
| [`v_theme_538()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | *FiveThirtyEight* | Grey background, thick lines |
| [`v_theme_wsj()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | *The Wall Street Journal* | Cream background, dotted grid |
| [`v_theme_ggplot2()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | ggplot2 | Grey panel, white grid, same colors |
| [`v_theme_few()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | Stephen Few | Thin frame, no grid, soft colors |
| [`v_theme_tufte()`](https://dreamrs.github.io/vchartr/reference/v_theme_tufte.md) | Edward Tufte | As little ink as possible |
| [`v_theme_dubois()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | W.E.B. Du Bois | Parchment background, outlined bars |
| [`v_theme_okabe_ito()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md) | Masataka Okabe and Kei Ito | Color-blind friendly palette |

They only imitate a style: they are not official themes and are not
affiliated with these publications. Their fonts are not included in the
package, similar fonts are used instead.

The same two charts are used for all themes:

``` r

lines <- subset(co2_emissions, country %in% c("China", "India", "United States")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita, color = country)) %>%
  v_labs(
    title = "CO2 emissions per capita",
    subtitle = "In tonnes per person"
  )

bars <- subset(electricity_mix, country %in% c("Germany", "Brazil", "South Korea")) %>%
  vchart() %>%
  v_bar(aes(country, generation, fill = source)) %>%
  v_labs(
    title = "Electricity generation by source",
    subtitle = "Data for 2023, in TWh"
  )
```

Add the theme **after** the layers: it depends on the type of chart,
e.g. the grid is vertical for horizontal bars.

## The Economist

Horizontal grid, values on the right, and a red mark in the top left
corner.

``` r

lines %>% v_theme_economist()
```

``` r

bars %>% v_theme_economist()
```

Values can be kept on the left and the mark removed:

``` r

lines %>% v_theme_economist(y_right = FALSE, mark = FALSE)
```

## Financial Times

The salmon background is the color of the paper of the newspaper.

``` r

lines %>% v_theme_ft()
```

``` r

bars %>% v_theme_ft()
```

## FiveThirtyEight

Bold title, visible grid and thick lines: a good choice for charts with
few series.

``` r

lines %>% v_theme_538()
```

``` r

bars %>% v_theme_538()
```

## The Wall Street Journal

Dotted grid, bold labels and a large serif title.

``` r

lines %>% v_theme_wsj()
```

``` r

bars %>% v_theme_wsj()
```

## ggplot2

Default theme of ggplot2. As in ggplot2, colors depend on the number of
groups, and grey is used without groups.

``` r

lines %>% v_theme_ggplot2()
```

``` r

bars %>% v_theme_ggplot2()
```

The grey panel is drawn for each facet:

``` r

vchart(ggplot2::mpg) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(drv), ncol = 3) %>%
  v_theme_ggplot2()
```

## Few

Sober theme for dashboards, following recommendations of Stephen Few:
data is framed by a thin line, without grid.

``` r

lines %>% v_theme_few()
```

``` r

bars %>% v_theme_few()
```

## Tufte

Everything that doesn’t represent data is removed. For bars, the grid is
drawn over the bars.

``` r

lines %>% v_theme_tufte()
```

``` r

bars %>% v_theme_tufte()
```

See [Themes and
appearance](https://dreamrs.github.io/vchartr/articles/themes.html#tufte-theme)
to go further with range frames and direct labels.

## Du Bois

Inspired by the hand-drawn charts presented by W.E.B. Du Bois at the
1900 Paris Exposition.

``` r

lines %>% v_theme_dubois()
```

``` r

bars %>% v_theme_dubois()
```

## Okabe-Ito

Neutral theme with a palette designed to be distinguished by color-blind
people.

``` r

lines %>% v_theme_okabe_ito()
```

``` r

bars %>% v_theme_okabe_ito()
```

## Modify a theme

All arguments of
[`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md)
can be used to modify a theme, for example to use its style with your
own colors:

``` r

lines %>%
  v_theme_ft(
    .colorPalette = c("#112446", "#EF6C00", "#00897B"),
    .backgroundColor = "#FFFFFF"
  )
```

## Use a theme for all charts

Use the option `vchartr.theme` to apply a theme to all charts of a
document or a Shiny application:

``` r

options(vchartr.theme = v_theme_economist)

bars
```

``` r

options(vchartr.theme = NULL)
```

To modify the theme, use a function:

``` r

options(vchartr.theme = function(vc) {
  v_theme_economist(vc, y_right = FALSE)
})
```

To create your own theme, see [Themes and
appearance](https://dreamrs.github.io/vchartr/articles/themes.md).
