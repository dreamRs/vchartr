# Shiny bindings for vchart

Output and render functions for using
[`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
within Shiny applications and interactive Rmd documents.

## Usage

``` r
vchartOutput(outputId, width = "100%", height = "400px")

renderVchart(expr, env = parent.frame(), quoted = FALSE)
```

## Arguments

- outputId:

  output variable to read from

- width, height:

  Must be a valid CSS unit (like `"100%"`, `"400px"`, `"auto"`) or a
  number, which will be coerced to a string and have `"px"` appended.

- expr:

  An expression that generates an HTML widget (or a
  [promise](https://rstudio.github.io/promises/) of an HTML widget).

- env:

  The environment in which to evaluate `expr`.

- quoted:

  Is `expr` a quoted expression (with
  [`quote()`](https://rdrr.io/r/base/substitute.html))? This is useful
  if you want to save an expression in a variable.

## Value

An output or render function that enables the use of the widget within
Shiny applications.

## Details

In Shiny, clicking on an element of the chart sends the corresponding
data to the server in `input$<outputId>_click`, a list with:

- `data`: the data of the clicked element (or a list of data for
  elements spanning several data points, e.g. a line),

- `serie_id`: the ID of the serie the element belongs to.

Other inputs are sent according to the components of the chart:

- `input$<outputId>_brush`: when an area is selected with a brush (see
  [`v_specs_brush()`](https://dreamrs.github.io/vchartr/reference/v_specs_brush.md)),
  a list with `data`, the data of the elements in the selected area
  (`NULL` when the selection is removed).

- `input$<outputId>_datazoom`: when the range is changed with a data
  zoom (see
  [`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md)),
  a list with `start` and `end` (position of the range, between 0 and 1)
  and `startValue` and `endValue` (values on the axis).

- `input$<outputId>_legend`: when items are selected or unselected in a
  legend, the selected items.

Dates are sent as numbers (days since 1970-01-01 for `Date`, seconds for
`POSIXct`).

To update a chart without re-rendering it, see
[`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md).

## Examples

``` r

library(shiny)
library(bslib)
#> 
#> Attaching package: ‘bslib’
#> The following object is masked from ‘package:utils’:
#> 
#>     page
library(vchartr)

ui <- page_fluid(
  tags$div(
    style = "max-width: 900px; margin: auto;",
    tags$h2("vchart in shiny"),
    radioButtons(
      inputId = "data",
      label = "Show:",
      choiceNames = c("electricity mix by country", "countries generation by sources"),
      choiceValues = c("mix", "sources"),
      inline = TRUE
    ),
    conditionalPanel(
      condition = "input.data == 'mix'",
      selectInput(
        inputId = "country",
        label = "Select country:",
        choices = unique(electricity_mix$country)
      )
    ),
    conditionalPanel(
      condition = "input.data == 'sources'",
      selectInput(
        inputId = "source",
        label = "Select source:",
        choices = unique(electricity_mix$source)
      )
    ),
    vchartOutput(outputId = "mychart", height = "500px"),
    verbatimTextOutput(outputId = "click"),
    radioButtons(
      inputId = "type",
      label = "Represent as:",
      choices = c("bar", "pie", "treemap", "circlepacking"),
      inline = TRUE
    ),
    checkboxInput(
      inputId = "show_label",
      label = "Show label ?"
    )
  )
)

server <- function(input, output, session) {

  output$mychart <- renderVchart({

    if (input$data == "mix") {
      elec_data <- subset(electricity_mix, country == input$country)
      mapping <- aes(source, generation, fill = source)
    } else {
      elec_data <- subset(electricity_mix, source == input$source)
      mapping <- aes(country, generation, fill = country)
    }

    vc <- vchart(elec_data, mapping = mapping)
    if (input$type == "bar") {
      vc <- vc %>% 
        v_bar(serie_id = "bar_serie") %>%
        v_specs_legend(visible = FALSE) %>%
        v_specs(
          xField = "x",
          label = list(visible = input$show_label),
          serie_id = "bar_serie"
        )
    } else if (input$type == "pie") {
      vc <- vc %>% 
        v_pie(label = list(visible = input$show_label))
    } else if (input$type == "treemap") {
      vc <- vc %>% 
        v_treemap(label = list(visible = input$show_label))
    } else if (input$type == "circlepacking") {
      vc <- vc %>% 
        v_circlepacking(label = list(style = list(visible = input$show_label)))
    }
    vc %>%
      v_scale_color_manual(c(
        "oil" = "#80549f",
        "coal" = "#a68832",
        "solar" = "#d66b0d",
        "gas" = "#f20809",
        "wind" = "#72cbb7",
        "hydro" = "#2672b0",
        "nuclear" = "#e4a701"
      ))
  })

  output$click <- renderPrint({
    # data of the clicked element
    input$mychart_click
  })

}

if (interactive())
  shinyApp(ui, server)
```
