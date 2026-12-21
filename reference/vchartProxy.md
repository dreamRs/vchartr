# Proxy for vchart in Shiny

Update a chart already displayed in a Shiny application without
re-creating it: only the changes are sent to the browser, and the chart
is animated from its current state.

## Usage

``` r
vchartProxy(shinyId, session = shiny::getDefaultReactiveDomain())
```

## Arguments

- shinyId:

  Output ID of the chart (the `outputId` used in
  [`vchartOutput()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)).

- session:

  The Shiny session object.

## Value

A `vchart_proxy` object, to use with
[`v_proxy_data()`](https://dreamrs.github.io/vchartr/reference/v_proxy_data.md),
[`v_proxy_specs()`](https://dreamrs.github.io/vchartr/reference/v_proxy_specs.md),
[`v_proxy_theme()`](https://dreamrs.github.io/vchartr/reference/v_proxy_theme.md),
[`v_proxy_select()`](https://dreamrs.github.io/vchartr/reference/v_proxy_select.md)
or
[`v_proxy_legend()`](https://dreamrs.github.io/vchartr/reference/v_proxy_legend.md).

## Details

Updates made with a proxy on a chart not drawn yet (e.g. with
`lazy = TRUE`, see
[`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)) are
applied once the chart is drawn. Updates made with a proxy are lost if
the chart is re-rendered (i.e. if the expression in
[`renderVchart()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)
is re-executed).

## See also

[vchart-shiny](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)
for the inputs sent by the chart.

## Examples

``` r
library(shiny)
library(vchartr)

ui <- fluidPage(
  tags$h2("Update a chart with a proxy"),
  fluidRow(
    column(
      width = 4,
      actionButton("data", "Random data"),
      textInput("title", "Title:", value = "Electricity generation"),
      checkboxInput("dark", "Dark theme"),
      selectInput(
        inputId = "select",
        label = "Select source:",
        choices = c("", unique(electricity_mix$source))
      ),
      checkboxGroupInput(
        inputId = "legend",
        label = "Show in legend:",
        choices = c("Low carbon", "Fossil fuels"),
        selected = c("Low carbon", "Fossil fuels")
      )
    ),
    column(
      width = 8,
      vchartOutput("chart"),
      verbatimTextOutput("inputs")
    )
  )
)

server <- function(input, output, session) {

  mix <- subset(electricity_mix, country == "France")

  output$chart <- renderVchart({
    vchart(mix) %>%
      v_bar(
        aes(source, generation, fill = type),
        data_id = "mix",
        bar = list(
          state = list(
            selected = list(stroke = "#000", lineWidth = 2),
            selected_reverse = list(fillOpacity = 0.3)
          )
        )
      ) %>%
      v_specs(title = list(text = "Electricity generation")) %>%
      v_specs_brush(type = "x")
  })

  # Update data
  observeEvent(input$data, {
    mix$generation <- round(runif(nrow(mix), 0, 400))
    vchartProxy("chart") %>%
      v_proxy_data(mix, aes(source, generation, fill = type), data_id = "mix")
  })

  # Update options
  observeEvent(input$title, {
    vchartProxy("chart") %>%
      v_proxy_specs(title = list(text = input$title))
  }, ignoreInit = TRUE)

  # Update theme
  observeEvent(input$dark, {
    if (input$dark) {
      vchartProxy("chart") %>%
        v_proxy_theme(
          .backgroundColor = "#1B1E23",
          .primaryFontColor = "#FDFDFD",
          .secondaryFontColor = "#BBBDC3",
          .axisLabelFontColor = "#BBBDC3"
        )
    } else {
      vchartProxy("chart") %>%
        v_proxy_theme()
    }
  }, ignoreInit = TRUE)

  # Select elements
  observeEvent(input$select, {
    vchartProxy("chart") %>%
      v_proxy_select(x = if (nzchar(input$select)) input$select)
  }, ignoreInit = TRUE)

  # Items in legend
  observeEvent(input$legend, {
    vchartProxy("chart") %>%
      v_proxy_legend(selected = input$legend)
  }, ignoreInit = TRUE, ignoreNULL = FALSE)

  # Inputs sent by the chart
  output$inputs <- renderPrint({
    str(list(
      click = input$chart_click,
      brush = input$chart_brush,
      legend = input$chart_legend,
      datazoom = input$chart_datazoom
    ))
  })
}

if (interactive())
  shinyApp(ui, server)
```
