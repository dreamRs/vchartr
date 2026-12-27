
#' Dataviz themes
#'
#' Ready to use themes inspired by the style of well-known publications, authors and tools:
#'  * `v_theme_economist()`: *The Economist*, horizontal grid, values on the right and a red mark in the top left corner.
#'  * `v_theme_ft()`: *Financial Times*, salmon background and discreet grid.
#'  * `v_theme_538()`: *FiveThirtyEight*, light grey background, visible grid and thick lines.
#'  * `v_theme_wsj()`: *The Wall Street Journal*, cream background, dotted grid and bold labels.
#'  * `v_theme_ggplot2()`: default theme of ggplot2, grey panel with a white grid and same colors.
#'  * `v_theme_few()`: Stephen Few (*Show Me the Numbers*), thin grey frame, no grid and soft colors.
#'  * `v_theme_dubois()`: W.E.B. Du Bois, from the charts presented at the 1900 Paris Exposition.
#'  * `v_theme_okabe_ito()`: neutral theme with the palette of Masataka Okabe and Kei Ito, designed for color-blind people.
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Other options passed to [v_theme()], they take precedence over the ones of the theme.
#' @param y_right Display axis of values on the right, not used for charts with facets or horizontal bars.
#' @param mark Display the red mark in the top left corner.
#' @param panel Background color of the panel.
#'
#' @details
#' Grid is displayed for the axis of values, so the type of chart must be known:
#'  use these functions after adding layers.
#'
#' Fonts used by these publications are not included in the package, similar and widely available fonts are used instead,
#'  use `fontFamily` to choose another one. These themes are not affiliated with or endorsed by the publications cited.
#'
#' All themes can be used as a global theme, e.g. with `options(vchartr.theme = v_theme_ft)`.
#'  If one of these themes is used on a chart, the global theme is ignored.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @name themes-dataviz
#'
#' @seealso [v_theme()] to create your own theme, [v_theme_tufte()] for a theme inspired by Edward Tufte.
#'
#' @example examples/themes_dataviz.R
v_theme_economist <- function(vc, ..., y_right = TRUE, mark = TRUE) {
  theme <- list(
    .colorPalette = c("#006BA2", "#3EBCD2", "#DB444B", "#EBB434", "#379A8B", "#9A607F", "#B4BA39", "#758D99"),
    .backgroundColor = "#FFFFFF",
    .primaryFontColor = "#121212",
    .secondaryFontColor = "#3F3F3F",
    .tertiaryFontColor = "#3F3F3F",
    .axisLabelFontColor = "#3F3F3F",
    fontFamily = "'Fira Sans', 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif",
    component = axes_theme(
      vc,
      grid = list(stroke = "#B7C6CF", lineWidth = 1, lineDash = list(0)),
      line = list(stroke = "#121212", lineWidth = 1.25),
      title = list(
        textStyle = list(fontWeight = "bold", fontSize = 18),
        subtextStyle = list(fontSize = 14)
      )
    ),
    markByName = list(line = list(style = list(lineWidth = 2.5)))
  )
  complete_theme(
    vc, theme, list(...),
    list(y_right = isTRUE(y_right), mark = if (isTRUE(mark)) "#E3120B")
  )
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_ft <- function(vc, ...) {
  theme <- list(
    .colorPalette = c("#0F5499", "#990F3D", "#0D7680", "#FF8833", "#593380", "#96CC28", "#FF7FAA", "#00994D"),
    .backgroundColor = "#FFF1E5",
    .popupBackgroundColor = "#FFF9F5",
    .primaryFontColor = "#33302E",
    .secondaryFontColor = "#66605C",
    .tertiaryFontColor = "#66605C",
    .axisLabelFontColor = "#66605C",
    fontFamily = "Metric, 'Helvetica Neue', Helvetica, Arial, sans-serif",
    component = axes_theme(
      vc,
      grid = list(stroke = "#E6D9CE", lineWidth = 1, lineDash = list(0)),
      line = list(stroke = "#66605C", lineWidth = 1),
      tick = list(stroke = "#66605C", lineWidth = 1),
      title = list(
        textStyle = list(
          fontWeight = "normal", fontSize = 20,
          fontFamily = "'Financier Display', Georgia, 'Times New Roman', serif"
        ),
        subtextStyle = list(fontSize = 14)
      )
    ),
    markByName = list(line = list(style = list(lineWidth = 2.5)))
  )
  complete_theme(vc, theme, list(...))
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_538 <- function(vc, ...) {
  theme <- list(
    .colorPalette = c("#008FD5", "#FC4F30", "#E5AE38", "#6D904F", "#8B8B8B", "#810F7C", "#00A2A5", "#B5651D"),
    .backgroundColor = "#F0F0F0",
    .popupBackgroundColor = "#FFFFFF",
    .primaryFontColor = "#3C3C3C",
    .secondaryFontColor = "#3C3C3C",
    .tertiaryFontColor = "#3C3C3C",
    .axisLabelFontColor = "#7A7A7A",
    fontFamily = "'Atlas Grotesk', 'Helvetica Neue', Helvetica, Arial, sans-serif",
    component = axes_theme(
      vc,
      grid = list(stroke = "#D2D2D2", lineWidth = 1, lineDash = list(0)),
      both = TRUE,
      title = list(
        textStyle = list(fontWeight = "bold", fontSize = 22),
        subtextStyle = list(fontSize = 15)
      )
    ),
    markByName = list(
      line = list(style = list(lineWidth = 4)),
      point = list(style = list(size = 9))
    )
  )
  complete_theme(vc, theme, list(...))
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_wsj <- function(vc, ...) {
  theme <- list(
    .colorPalette = c("#C72E29", "#016392", "#BE9C2E", "#098154", "#FB832D", "#000000", "#7A4E9E", "#7C878E"),
    .backgroundColor = "#F8F2E4",
    .popupBackgroundColor = "#FFFFFF",
    .primaryFontColor = "#000000",
    .secondaryFontColor = "#333333",
    .tertiaryFontColor = "#333333",
    .axisLabelFontColor = "#000000",
    fontFamily = "Retina, 'Helvetica Neue', Helvetica, Arial, sans-serif",
    component = axes_theme(
      vc,
      grid = list(stroke = "#555555", lineWidth = 1, lineDash = list(1, 3)),
      line = list(stroke = "#000000", lineWidth = 1),
      tick = list(stroke = "#000000", lineWidth = 1),
      label = list(fontWeight = "bold"),
      title = list(
        textStyle = list(
          fontWeight = "bold", fontSize = 24,
          fontFamily = "Escrow, Georgia, 'Times New Roman', serif"
        ),
        subtextStyle = list(fontSize = 14)
      )
    ),
    markByName = list(line = list(style = list(lineWidth = 2.5)))
  )
  complete_theme(vc, theme, list(...))
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_ggplot2 <- function(vc, ..., panel = "#EBEBEB") {
  theme <- list(
    .backgroundColor = "#FFFFFF",
    .primaryFontColor = "#000000",
    .secondaryFontColor = "#000000",
    .tertiaryFontColor = "#000000",
    .axisLabelFontColor = "#4D4D4D",
    fontFamily = "Helvetica, Arial, sans-serif",
    component = axes_theme(
      vc,
      grid = list(stroke = "#FFFFFF", lineWidth = 1.25, lineDash = list(0)),
      both = TRUE,
      tick = list(stroke = "#333333", lineWidth = 1),
      tick_values = TRUE,
      title = list(
        textStyle = list(fontWeight = "normal", fontSize = 18),
        subtextStyle = list(fontSize = 14)
      )
    ),
    markByName = list(
      line = list(style = list(lineWidth = 1.5)),
      point = list(style = list(size = 6)),
      boxPlot = list(style = list(fill = "#FFFFFF"))
    )
  )
  args <- list(...)
  vc <- complete_theme(vc, theme, args, list(panel = panel))
  if (is.null(args$.colorPalette)) {
    # as in ggplot2, colors depend on the number of groups
    vc$x$specs$theme$colorScheme$default$dataScheme <- c(
      list(list(maxDomainLength = 1, scheme = list("#595959"))),
      lapply(2:12, function(n) {
        list(maxDomainLength = n, scheme = as.list(scales::hue_pal()(n)))
      }),
      list(list(scheme = as.list(scales::hue_pal()(20))))
    )
  }
  return(vc)
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_few <- function(vc, ...) {
  theme <- list(
    .colorPalette = c("#5DA5DA", "#FAA43A", "#60BD68", "#F17CB0", "#B2912F", "#B276B2", "#DECF3F", "#F15854", "#4D4D4D"),
    .backgroundColor = "#FFFFFF",
    .primaryFontColor = "#000000",
    .secondaryFontColor = "#4D4D4D",
    .tertiaryFontColor = "#4D4D4D",
    .axisLabelFontColor = "#4D4D4D",
    fontFamily = "'Helvetica Neue', Helvetica, Arial, sans-serif",
    component = axes_theme(
      vc,
      tick = list(stroke = "#8C8C8C", lineWidth = 1),
      tick_values = TRUE,
      title = list(
        textStyle = list(fontWeight = "normal", fontSize = 18),
        subtextStyle = list(fontSize = 14)
      )
    ),
    markByName = list(line = list(style = list(lineWidth = 2)))
  )
  complete_theme(vc, theme, list(...), list(region = list(stroke = "#8C8C8C", lineWidth = 1)))
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_dubois <- function(vc, ...) {
  outline <- list(style = list(stroke = "#1A1A1A", lineWidth = 0.75))
  theme <- list(
    .colorPalette = c("#DC143C", "#FFC72C", "#2E6B4F", "#1A1A1A", "#4682B4", "#7B5236", "#E8A7A1", "#C9AE86"),
    .backgroundColor = "#EADFCB",
    .popupBackgroundColor = "#F6F0E4",
    .primaryFontColor = "#1A1A1A",
    .secondaryFontColor = "#3D362C",
    .tertiaryFontColor = "#3D362C",
    .axisLabelFontColor = "#3D362C",
    fontFamily = "'Public Sans', 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif",
    component = axes_theme(
      vc,
      grid = list(stroke = "#D0BFA3", lineWidth = 1, lineDash = list(0)),
      line = list(stroke = "#1A1A1A", lineWidth = 1),
      title = list(
        align = "center",
        textStyle = list(fontWeight = "bold", fontSize = 20, align = "center"),
        subtextStyle = list(fontSize = 14, align = "center")
      )
    ),
    markByName = list(
      bar = outline,
      pie = outline,
      rose = outline,
      line = list(style = list(lineWidth = 3))
    )
  )
  complete_theme(vc, theme, list(...))
}


#' @export
#'
#' @rdname themes-dataviz
v_theme_okabe_ito <- function(vc, ...) {
  theme <- list(
    .colorPalette = c("#0072B2", "#E69F00", "#009E73", "#CC79A7", "#56B4E9", "#D55E00", "#F0E442", "#000000"),
    .backgroundColor = "#FFFFFF",
    .primaryFontColor = "#222222",
    .secondaryFontColor = "#555555",
    .tertiaryFontColor = "#555555",
    .axisLabelFontColor = "#555555",
    component = axes_theme(
      vc,
      grid = list(stroke = "#E5E5E5", lineWidth = 1, lineDash = list(0)),
      line = list(stroke = "#888888", lineWidth = 1)
    ),
    markByName = list(line = list(style = list(lineWidth = 2.5)))
  )
  complete_theme(vc, theme, list(...))
}



# Utils -------------------------------------------------------------------

# Bars are horizontal: values are on the X axis
is_horizontal <- function(vc) {
  any(vapply(
    X = vc$x$specs$series,
    FUN = function(x) identical(x$direction, "horizontal"),
    FUN.VALUE = logical(1)
  ))
}

# Style of axes (and other components) for a theme:
# * grid: lines of the grid for axis of values (or for both axes)
# * line: line of the other axis
# * tick: ticks of the other axis (or both axes if tick_values = TRUE)
axes_theme <- function(vc,
                       grid = NULL,
                       line = NULL,
                       tick = NULL,
                       label = NULL,
                       both = FALSE,
                       tick_values = FALSE,
                       ...) {
  stopifnot(
    "'vc' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  element <- function(style, visible = TRUE) {
    if (is.null(style) || !visible)
      return(list(visible = FALSE))
    list(visible = TRUE, style = style)
  }
  axis_values <- list(
    grid = element(grid),
    domainLine = element(NULL),
    tick = element(tick, tick_values)
  )
  axis_other <- list(
    grid = element(grid, both),
    domainLine = element(line),
    tick = element(tick)
  )
  if (!is.null(label)) {
    axis_values$label <- list(style = label)
    axis_other$label <- list(style = label)
  }
  if (is_horizontal(vc)) {
    list(axisX = axis_values, axisY = axis_other, ...)
  } else {
    list(axisX = axis_other, axisY = axis_values, ...)
  }
}

# Apply a ready to use theme, `options` are elements that can't be defined in a VChart theme:
# they are added to the chart when it's rendered (see apply_theme_options())
complete_theme <- function(vc, theme, args = list(), options = list()) {
  if (!is.null(vc$x$theme_options)) {
    # replace the previous theme, don't mix them
    vc$x$specs$theme <- NULL
  }
  vc <- exec(v_theme, vc, !!!modifyList(theme, args))
  vc$x$theme_options <- options
  return(vc)
}

apply_theme_options <- function(widget) {
  options <- widget$x$theme_options
  widget$x$theme_options <- NULL
  if (is.null(options))
    return(widget)
  types <- vapply(widget$x$specs$series, function(x) x$type %||% "", character(1))
  if ("scatter" %in% types) {
    # line displayed by default for scatter plots, it must be defined by the theme
    widget$x$specs$axes <- lapply(widget$x$specs$axes, function(axis) {
      if (identical(axis$domainLine, list(visible = TRUE)))
        axis$domainLine <- NULL
      axis
    })
  }
  orients <- vapply(widget$x$specs$axes, function(x) x$orient %||% "", character(1))
  cartesian <- any(orients %in% c("bottom", "left"))
  if (!is.null(options$region) && cartesian) {
    regions <- widget$x$specs$region %||% list(list())
    widget$x$specs$region <- lapply(regions, function(region) {
      # not for titles of facets
      if (!grepl("^indicator_", region$id %||% ""))
        region$style <- modifyList(options$region, region$style %||% list())
      region
    })
  }
  if (!is.null(options$panel) && cartesian) {
    # style of a region is drawn over the grid, so use rectangles behind it
    regions <- widget$x$specs$region %||% list(list())
    index <- which(!grepl("^indicator_", vapply(regions, function(x) x$id %||% "", character(1))))
    widget$x$specs$customMark <- c(
      widget$x$specs$customMark,
      lapply(index, panel_mark, fill = options$panel)
    )
  }
  if (isTRUE(options$y_right) && !"right" %in% orients && sum(orients == "left") == 1) {
    if (!is_band_axis(widget, "left"))
      widget$x$specs$axes[[which(orients == "left")]]$orient <- "right"
  }
  if (!is.null(options$mark)) {
    widget$x$specs$customMark <- c(widget$x$specs$customMark, list(list(
      type = "rect",
      interactive = FALSE,
      style = list(x = 20, y = 0, width = 36, height = 9, fill = options$mark)
    )))
  }
  return(widget)
}

# Rectangle at the position of a region, below the grid
panel_mark <- function(index, fill) {
  region <- sprintf("ctx.vchart.getChart().getAllRegions()[%s]", index - 1)
  list(
    type = "rect",
    interactive = FALSE,
    zIndex = 1,
    style = list(
      x = JS(sprintf("(datum, ctx) => %s.getLayoutStartPoint().x", region)),
      y = JS(sprintf("(datum, ctx) => %s.getLayoutStartPoint().y", region)),
      width = JS(sprintf("(datum, ctx) => %s.getLayoutRect().width", region)),
      height = JS(sprintf("(datum, ctx) => %s.getLayoutRect().height", region)),
      fill = fill
    )
  )
}
