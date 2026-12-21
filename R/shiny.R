
#' Shiny bindings for vchart
#'
#' Output and render functions for using [vchart()] within Shiny
#' applications and interactive Rmd documents.
#'
#' @details
#' In Shiny, clicking on an element of the chart sends the corresponding data to the server
#'  in `input$<outputId>_click`, a list with:
#'   * `data`: the data of the clicked element (or a list of data for elements
#'     spanning several data points, e.g. a line),
#'   * `serie_id`: the ID of the serie the element belongs to.
#'
#' Other inputs are sent according to the components of the chart:
#'   * `input$<outputId>_brush`: when an area is selected with a brush (see [v_specs_brush()]),
#'     a list with `data`, the data of the elements in the selected area
#'     (`NULL` when the selection is removed).
#'   * `input$<outputId>_datazoom`: when the range is changed with a data zoom
#'     (see [v_specs_datazoom()]), a list with `start` and `end` (position of the range,
#'     between 0 and 1) and `startValue` and `endValue` (values on the axis).
#'   * `input$<outputId>_legend`: when items are selected or unselected in a legend,
#'     the selected items.
#'
#' Dates are sent as numbers (days since 1970-01-01 for `Date`, seconds for `POSIXct`).
#'
#' To update a chart without re-rendering it, see [vchartProxy()].
#'
#' @inheritParams htmlwidgets::shinyWidgetOutput
#' @inheritParams htmlwidgets::shinyRenderWidget
#'
#' @name vchart-shiny
#'
#' @export
#'
#' @importFrom htmlwidgets shinyWidgetOutput
#' 
#' @return An output or render function that enables the use of the widget within Shiny applications.
#'
#' @example examples/shiny.R
vchartOutput <- function(outputId, width = "100%", height = "400px"){
  shinyWidgetOutput(outputId, "vchart", width, height, package = "vchartr")
}

#' @rdname vchart-shiny
#' @export
#'
#' @importFrom htmlwidgets shinyRenderWidget
renderVchart <- function(expr, env = parent.frame(), quoted = FALSE) {
  if (!quoted) { expr <- substitute(expr) } # force quoted
  htmlwidgets::shinyRenderWidget(expr, vchartOutput, env, quoted = TRUE)
}
