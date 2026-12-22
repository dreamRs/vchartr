# Interactions and Shiny

``` r

library(vchartr)
```

## Data zoom

Add a slider below the chart to zoom on a range of values with
[`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md).
By default, you can also select a range on the chart to zoom in:

``` r

vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_specs_datazoom()
```

Format labels of the slider, and set the initial range:

``` r

subset(co2_emissions, country %in% c("China", "United States", "India")) %>%
  vchart() %>%
  v_line(aes(year, co2, color = country)) %>%
  v_specs_datazoom(
    start = "{label:.0f}",
    end = "{label:.0f}",
    startValue = 1990,
    brush = FALSE
  )
```

## Legend interactions

Click on legend items to hide or show series. Use `focus` to also allow
highlighting a single serie:

``` r

subset(co2_emissions, country %in% c("China", "India", "United States", "Germany", "Japan")) %>%
  vchart() %>%
  v_line(aes(year, co2, color = country)) %>%
  v_specs_legend(item = list(focus = TRUE))
```

## Drill down

Hierarchical charts allow to drill down in the data by clicking an
element (`drill = TRUE` by default):

``` r

vchart(countries_gdp) %>%
  v_treemap(
    aes(lvl1 = REGION_UN, lvl2 = SUBREGION, lvl3 = ADMIN, value = GDP_MD),
    label = list(visible = TRUE)
  )
```

## JavaScript events

Execute JavaScript code when an event occurs with
[`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md),
see the [list of events](https://www.visactor.io/vchart/api/API/event)
in VChart documentation:

``` r

vchart(top_generation) %>%
  v_bar(aes(country, electricity_generation)) %>%
  v_event(
    name = "click",
    params = list(level = "mark", type = "bar"),
    fun = JS("e => alert(e.datum.x + ': ' + Math.round(e.datum.y) + ' TWh')")
  )
```

## Shiny

Use
[`vchartOutput()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)
and
[`renderVchart()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)
to display charts in Shiny applications. When a chart is updated, it’s
modified in place (with an animation) instead of being redrawn:

``` r

library(shiny)
library(vchartr)

ui <- fluidPage(
  selectInput("country", "Country:", unique(electricity_mix$country)),
  vchartOutput("chart", height = "400px")
)

server <- function(input, output, session) {
  output$chart <- renderVchart({
    subset(electricity_mix, country == input$country) %>%
      vchart() %>%
      v_bar(aes(source, generation, fill = source))
  })
}

shinyApp(ui, server)
```

### Retrieve clicked data

Clicking an element of a chart sends its data to the server in
`input$<outputId>_click`, a list with `data` (the data of the element,
with aesthetics names) and `serie_id` (the ID of the serie):

``` r

ui <- fluidPage(
  vchartOutput("chart", height = "400px"),
  verbatimTextOutput("clicked")
)

server <- function(input, output, session) {
  output$chart <- renderVchart({
    vchart(top_generation) %>%
      v_bar(aes(country, electricity_generation), serie_id = "generation")
  })
  output$clicked <- renderPrint({
    input$chart_click
  })
}

shinyApp(ui, server)
```

Clicking on the bar for China returns:

``` r

#> $data
#> $data$x
#> [1] "China"
#>
#> $data$y
#> [1] 9459.59
#>
#> $serie_id
#> [1] "generation"
```

This can be used to filter other outputs, or to drill down in data. Note
that dates are sent as numbers: days since 1970-01-01 for `Date`,
seconds for `POSIXct`.

### Brush, data zoom and legend

Other inputs are available depending on the components of the chart:

- `input$<outputId>_brush`: data of the elements selected with a brush.
  Add a brush with
  [`v_specs_brush()`](https://dreamrs.github.io/vchartr/reference/v_specs_brush.md),
  use `type = "x"` to select a range on the horizontal axis, or
  `type = "polygon"` for a free selection. The value is `NULL` when the
  selection is removed.
- `input$<outputId>_datazoom`: range displayed with a data zoom (see
  [`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md)),
  with `start` and `end` (position between 0 and 1) and `startValue` and
  `endValue` (values on the axis).
- `input$<outputId>_legend`: items selected in the legend, when the user
  clicks on it.

``` r

library(shiny)
library(vchartr)

ui <- fluidPage(
  vchartOutput("chart"),
  tableOutput("selected")
)

server <- function(input, output, session) {
  output$chart <- renderVchart({
    vchart(palmerpenguins::penguins) %>%
      v_scatter(aes(bill_length_mm, bill_depth_mm, color = species)) %>%
      v_specs_brush()
  })
  output$selected <- renderTable({
    req(input$chart_brush)
    do.call(rbind, lapply(input$chart_brush$data, as.data.frame))
  })
}

shinyApp(ui, server)
```

### Update a chart with a proxy

Re-rendering a chart sends all its options and data to the browser. To
change only one aspect of a chart already displayed, use
[`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md)
with one of these functions:

- [`v_proxy_data()`](https://dreamrs.github.io/vchartr/reference/v_proxy_data.md):
  replace data (use the `data_id` argument of layer functions to
  identify the data to update).
- [`v_proxy_specs()`](https://dreamrs.github.io/vchartr/reference/v_proxy_specs.md):
  update options (title, axes, labels, …), merged with current options.
- [`v_proxy_theme()`](https://dreamrs.github.io/vchartr/reference/v_proxy_theme.md):
  change the theme, e.g. to switch to a dark mode.
- [`v_proxy_select()`](https://dreamrs.github.io/vchartr/reference/v_proxy_select.md):
  set elements in selected state.
- [`v_proxy_legend()`](https://dreamrs.github.io/vchartr/reference/v_proxy_legend.md):
  choose items selected in the legend.

``` r

library(shiny)
library(vchartr)

ui <- fluidPage(
  actionButton("update", "Random data"),
  checkboxInput("dark", "Dark mode"),
  vchartOutput("chart")
)

server <- function(input, output, session) {
  mix <- subset(electricity_mix, country == "France")

  output$chart <- renderVchart({
    vchart(mix) %>%
      v_bar(aes(source, generation, fill = type), data_id = "mix")
  })

  observeEvent(input$update, {
    mix$generation <- runif(nrow(mix), 0, 400)
    vchartProxy("chart") %>%
      v_proxy_data(mix, aes(source, generation, fill = type), data_id = "mix")
  })

  observeEvent(input$dark, {
    if (input$dark) {
      vchartProxy("chart") %>%
        v_proxy_theme(.backgroundColor = "#1B1E23", .primaryFontColor = "#FDFDFD")
    } else {
      vchartProxy("chart") %>%
        v_proxy_theme()
    }
  }, ignoreInit = TRUE)
}

shinyApp(ui, server)
```

Updates made with a proxy are animated and keep the range displayed with
a data zoom and the value chosen in the select menu (`select`
aesthetic). They are lost if the chart is re-rendered with
[`renderVchart()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md).
See
[`?vchartProxy`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md)
for a complete example.
