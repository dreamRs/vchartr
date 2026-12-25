
#' Proxy for vchart in Shiny
#'
#' Update a chart already displayed in a Shiny application without
#'  re-creating it: only the changes are sent to the browser, and the chart
#'  is animated from its current state.
#'
#' @param shinyId Output ID of the chart (the `outputId` used in [vchartOutput()]).
#' @param session The Shiny session object.
#'
#' @return A `vchart_proxy` object, to use with [v_proxy_data()],
#'  [v_proxy_specs()], [v_proxy_theme()], [v_proxy_select()] or [v_proxy_legend()].
#' @export
#'
#' @details
#' Updates made with a proxy on a chart not drawn yet (e.g. with `lazy = TRUE`,
#'  see [vchart()]) are applied once the chart is drawn.
#'  Updates made with a proxy are lost if the chart is re-rendered
#'  (i.e. if the expression in [renderVchart()] is re-executed).
#'
#' @seealso [vchart-shiny] for the inputs sent by the chart.
#'
#' @example examples/proxy.R
vchartProxy <- function(shinyId, session = shiny::getDefaultReactiveDomain()) {
  rlang::check_installed("shiny", reason = "to use `vchartProxy()`.")
  if (is.null(session)) {
    stop("vchartProxy() must be called from the server function of a Shiny app.", call. = FALSE)
  }
  # in a module, add namespace if needed
  if (is.function(session$ns)) {
    prefix <- session$ns("")
    if (length(prefix) == 1 && nzchar(prefix) && !startsWith(shinyId, prefix))
      shinyId <- session$ns(shinyId)
  }
  structure(
    list(id = shinyId, session = session),
    class = "vchart_proxy"
  )
}

check_proxy <- function(proxy) {
  if (!inherits(proxy, "vchart_proxy"))
    stop("'proxy' must be created with vchartProxy().", call. = FALSE)
  invisible(proxy)
}

send_proxy <- function(proxy, method, args = list()) {
  check_proxy(proxy)
  args <- encode_data_frames(prepare_proxy_data(args))
  proxy$session$sendCustomMessage(
    type = "vchartr-proxy",
    message = list(
      id = proxy$id,
      method = method,
      args = args,
      # options defined with JS(), to evaluate in the browser
      evals = if (method %in% c("specs", "theme")) htmlwidgets::JSEvals(args)
    )
  )
  invisible(proxy)
}

# Shiny doesn't serialize data.frames by rows as htmlwidgets does: make sure that all
# columns can be sent by encode_data_frames(), dates are sent as when rendering the chart
prepare_proxy_data <- function(x) {
  if (is.data.frame(x)) {
    x <- dropArrayColumns(dropListColumns(x))
    x[] <- lapply(x, function(col) {
      if (inherits(col, c("Date", "POSIXt"))) {
        format(col)
      } else if (inherits(col, "difftime")) {
        as.numeric(col)
      } else {
        col
      }
    })
    return(x)
  }
  if (is.list(x) && !inherits(x, "JS_EVAL"))
    x[] <- lapply(x, prepare_proxy_data)
  return(x)
}


#' Update data of a chart with a proxy
#'
#' @param proxy A proxy created with [vchartProxy()].
#' @param data A `data.frame` with the new data.
#' @param mapping Aesthetics to use, as in the layer function used to
#'  create the chart (e.g. [v_bar()]). If `NULL`, `data` must have columns
#'  named after the aesthetics (`x`, `y`, `fill`, ...).
#' @param data_id ID of the data to update, as set with the `data_id` argument
#'  of the layer function. If `NULL`, the first data of the chart is updated.
#' @param facets For a chart with facets, variable(s) used in [v_facet_wrap()], wrapped in `vars(...)`.
#'  The panels are those of the initial chart: a panel without new data is empty, and new data
#'  that doesn't match a panel is ignored.
#'
#' @return The `proxy` object (invisibly).
#' @export
#'
#' @details
#' Data is converted in the same way as in layer functions (e.g. dates are sent as numbers).
#'  Statistical layers ([v_hist()], [v_boxplot()], [v_smooth()], ...) compute data
#'  in R: their data cannot be updated with a proxy, re-render the chart instead.
#'
#' @rdname v_proxy_data
#' @examples
#' \dontrun{
#' # in server:
#' observeEvent(input$update, {
#'   vchartProxy("mychart") %>%
#'     v_proxy_data(new_data, aes(x = month, y = value), data_id = "sales")
#' })
#' }
v_proxy_data <- function(proxy, data, mapping = NULL, data_id = NULL, facets = NULL) {
  check_proxy(proxy)
  data <- as.data.frame(data)
  if (!is.null(facets)) {
    if (is.character(facets))
      facets <- quos(!!!syms(facets))
    facets <- get_facets_values(data, facets)
  }
  if (!is.null(mapping)) {
    data <- eval_mapping_(data, mapping)
  } else {
    data <- dropColumns(data) # list and array columns can't be used in a chart
    data <- eval_mapping_(data, rlang::syms(stats::setNames(names(data), names(data))))
  }
  # rows can have been sorted
  rows <- as.integer(rownames(data))
  attributes(data) <- attributes(data)[c("names", "row.names", "class")]
  if (!is.null(facets)) {
    panels <- lapply(seq_len(max(0, facets$facet_id)), function(id) {
      data[facets$facet_id[rows] == id, , drop = FALSE]
    })
    keys <- if (length(panels) > 0) get_facets_keys(facets)
    return(send_proxy(proxy, "data", list(
      dataId = data_id,
      keys = as.list(keys),
      panels = panels,
      # to keep the order of the categories
      order = c(as.list(unique(data$x)), as.list(unique(data$y)))
    )))
  }
  send_proxy(proxy, "data", list(dataId = data_id, values = data))
}


#' Update options of a chart with a proxy
#'
#' @param proxy A proxy created with [vchartProxy()].
#' @param ... Options to update, they are merged with current options of the chart
#'  (see [v_specs()]). Elements of arrays (like `series` or `axes`) are merged by position.
#'
#' @return The `proxy` object (invisibly).
#' @export
#'
#' @examples
#' \dontrun{
#' # in server:
#' observeEvent(input$title, {
#'   vchartProxy("mychart") %>%
#'     v_proxy_specs(title = list(text = input$title))
#' })
#' }
v_proxy_specs <- function(proxy, ...) {
  send_proxy(proxy, "specs", list(specs = list(...)))
}


#' Update theme of a chart with a proxy
#'
#' @param proxy A proxy created with [vchartProxy()].
#' @param ... Arguments passed to [v_theme()].
#'
#' @return The `proxy` object (invisibly).
#' @export
#'
#' @details
#' The new theme replaces the current theme of the chart
#'  (including a theme set with option `vchartr.theme`).
#'
#' @examples
#' \dontrun{
#' # in server:
#' observeEvent(input$dark, {
#'   vchartProxy("mychart") %>%
#'     v_proxy_theme(
#'       .backgroundColor = if (input$dark) "#1B1E23" else "#FFFFFF",
#'       .primaryFontColor = if (input$dark) "#FDFDFD" else "#21252C"
#'     )
#' })
#' }
v_proxy_theme <- function(proxy, ...) {
  vc <- v_theme(vchart(), ...)
  theme <- vc$x$specs$theme %||% list()
  send_proxy(proxy, "theme", list(theme = theme))
}


#' Select elements of a chart with a proxy
#'
#' Set elements of a chart in selected state.
#'
#' @param proxy A proxy created with [vchartProxy()].
#' @param ... Named vectors of values used to find elements, names must be
#'  the aesthetics used to create the chart (e.g. `x = c("A", "B")`): elements matching
#'  values at the same position are selected. Use no arguments to clear selection.
#'
#' @return The `proxy` object (invisibly).
#' @export
#'
#' @details
#' Selected elements are styled with the `selected` state of the mark, and other elements
#'  with the `selected_reverse` state, e.g. for a bar chart:
#'  `v_bar(bar = list(state = list(selected = list(fill = "firebrick"), selected_reverse = list(fillOpacity = 0.3))))`.
#'
#' @examples
#' \dontrun{
#' # in server:
#' observeEvent(input$country, {
#'   vchartProxy("mychart") %>%
#'     v_proxy_select(x = input$country)
#' })
#' }
v_proxy_select <- function(proxy, ...) {
  values <- list(...)
  if (length(values) < 1 || all(lengths(values) == 0)) {
    return(send_proxy(proxy, "select", list(data = NULL)))
  }
  if (is.null(names(values)) || any(!nzchar(names(values))))
    stop("All arguments in '...' must be named.", call. = FALSE)
  values <- eval_mapping_(
    as.data.frame(values, check.names = FALSE, stringsAsFactors = FALSE),
    rlang::syms(stats::setNames(names(values), names(values)))
  )
  attributes(values) <- attributes(values)[c("names", "row.names", "class")]
  send_proxy(proxy, "select", list(data = values))
}


#' Set visible items of a legend with a proxy
#'
#' @param proxy A proxy created with [vchartProxy()].
#' @param selected Items of the legend to select (series to show).
#' @param index Index of the legend to update (if chart has several legends).
#'
#' @return The `proxy` object (invisibly).
#' @export
#'
#' @examples
#' \dontrun{
#' # in server:
#' observeEvent(input$series, {
#'   vchartProxy("mychart") %>%
#'     v_proxy_legend(selected = input$series)
#' })
#' }
v_proxy_legend <- function(proxy, selected, index = 1) {
  send_proxy(proxy, "legend", list(selected = I(as.character(selected)), index = index - 1))
}
