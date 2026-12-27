# Application used in shiny.spec.js
library(shiny)
library(vchartr)

data <- data.frame(
  g = rep(c("a", "b"), each = 4),
  x = rep(c("u", "u", "v", "v"), 2),
  s = rep(c("p", "q"), 4),
  y = c(1, 2, 3, 4, 10, 20, 30, 40)
)
data_a <- subset(data, g == "a")
series <- data.frame(d = as.Date("2024-01-01") + 0:99, y = 1:100)

actions <- c(
  "data", "dates", "specs", "js", "theme", "select_title", "facets", "zoom_title", "zoom_data",
  "legend", "recreate", "remove", "ghost", "add"
)

ui <- fluidPage(
  lapply(actions, function(id) actionButton(id, id)),
  vchartOutput("bar", height = "250px"),
  vchartOutput("menu", height = "250px"),
  vchartOutput("facet", height = "250px"),
  vchartOutput("zoom", height = "250px"),
  uiOutput("ui"),
  verbatimTextOutput("inputs")
)

server <- function(input, output, session) {
  exists <- reactiveVal(TRUE)

  output$bar <- renderVchart({
    vchart(data_a) %>%
      v_bar(aes(x, y, fill = s), data_id = "data") %>%
      v_specs_brush(type = "x")
  })
  output$menu <- renderVchart(vchart(data_a) %>% v_bar(aes(x, y, select = s)))
  output$facet <- renderVchart({
    vchart(data) %>%
      v_bar(aes(x, y, fill = s), stack = TRUE) %>%
      v_facet_wrap(vars(g))
  })
  output$zoom <- renderVchart({
    vchart(series) %>%
      v_line(aes(d, y)) %>%
      v_specs_datazoom(brush = FALSE)
  })
  output$ui <- renderUI({
    input$recreate
    if (exists()) vchartOutput("dynamic", height = "200px")
  })
  output$dynamic <- renderVchart({
    input$recreate
    vchart(data_a) %>% v_bar(aes(x, y)) %>% v_labs(title = "Initial")
  })
  output$inputs <- renderPrint({
    str(list(
      click = input$bar_click, brush = input$bar_brush, legend = input$bar_legend, zoom = input$zoom_datazoom
    ))
  })

  bar <- vchartProxy("bar")
  observeEvent(input$data, {
    v_proxy_data(bar, transform(data_a, y = y * 10), aes(x, y, fill = s), data_id = "data")
  })
  observeEvent(input$dates, {
    v_proxy_data(bar, transform(data_a, fill = s, day = as.Date("2024-01-01")), data_id = "data")
  })
  observeEvent(input$specs, v_proxy_specs(bar, title = list(text = "New title")))
  observeEvent(input$js, {
    v_proxy_specs(bar, axes = list(list(label = list(formatMethod = JS("v => v + ' EUR'")))))
  })
  observeEvent(input$theme, v_proxy_theme(bar, .backgroundColor = "#000000"))
  observeEvent(input$legend, v_proxy_legend(bar, selected = "p"))
  observeEvent(input$select_title, {
    vchartProxy("menu") %>% v_proxy_specs(title = list(text = "New title"))
  })
  observeEvent(input$facets, {
    vchartProxy("facet") %>%
      v_proxy_data(transform(data, y = y * 10), aes(x, y, fill = s), facets = vars(g))
  })
  observeEvent(input$zoom_title, {
    vchartProxy("zoom") %>% v_proxy_specs(title = list(text = "New title"))
  })
  observeEvent(input$zoom_data, {
    vchartProxy("zoom") %>% v_proxy_data(transform(series, y = 100 - y), aes(d, y))
  })
  observeEvent(input$remove, exists(FALSE))
  observeEvent(input$add, exists(TRUE))
  observeEvent(input$ghost, {
    vchartProxy("dynamic") %>% v_proxy_specs(title = list(text = "Ghost"))
  })
}

shinyApp(ui, server)
