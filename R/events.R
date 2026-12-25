
#' VChart events
#'
#' @param vc A chart initialized with [vchart()].
#' @param name Name of the event, e.g. `"click"`.
#' @param params Parameters to specifically monitor events in a certain part of the chart,
#'  e.g. `list(level = "mark", type = "bar")`. By default, events are monitored in the whole chart.
#' @param fun JavaScript function executed when the event occurs.
#' @param ... Not used.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/events.R
v_event <- function(vc,
                    name,
                    params = NULL,
                    fun,
                    ...) {
  stopifnot(
    "'vc' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  if (missing(fun) || !inherits(fun, "JS_EVAL"))
    stop("v_event(): `fun` must be a JavaScript function defined with JS().", call. = FALSE)
  if (is.null(vc$x$events)) {
    vc$x$events <- list(
      list(
        name = name,
        params = params,
        fun = fun
      )
    )
  } else {
    vc$x$events <- append(
      vc$x$events, 
      list(
        list(
          name = name,
          params = params,
          fun = fun
        )
      )
    )
  }
  return(vc)
}
