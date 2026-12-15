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
