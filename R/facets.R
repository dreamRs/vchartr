
#' @title Facets for vchart
#'
#' @description Create matrix of charts by row and column faceting variable (`v_facet_grid`),
#'  or by specified number of row and column for faceting variable(s) (`v_facet_wrap`).
#'
#' @param vc A chart initialized with [vchart()].
#' @param facets Variable(s) to use for facetting, wrapped in `vars(...)`.
#' @param nrow,ncol Number of row and column in output matrix.
#' @param scales Should scales be fixed (`"fixed"`, the default),
#'  free (`"free"`), or free in one dimension (`"free_x"`, `"free_y"`)?
#' @param labeller A function with one argument containing for each facet the value of the faceting variable.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang quos syms
#'
#' @example examples/facet_wrap.R
v_facet_wrap <- function(vc,
                         facets,
                         nrow = NULL,
                         ncol = NULL,
                         scales = c("fixed", "free", "free_y", "free_x"),
                         labeller = label_value) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  scales <- match.arg(scales)
  if (is.character(facets))
    facets <- quos(!!!syms(facets))
  if (!is.null(vc$x$specs$player) || !is.null(vc$x$select))
    stop("v_facet_wrap(): aesthetics `player` and `select` can't be used with facets.", call. = FALSE)
  if (identical(vc$x$specs$type, "rose") || identical(vc$x$specs$type, "funnel"))
    vc <- chart_as_series(vc)
  supported <- c(
    "bar", "line", "area", "scatter", "heatmap", "waterfall", "pie", "radar", "rose", "funnel"
  )
  unsupported <- setdiff(vc$x$type, supported)
  if (length(unsupported) > 0) {
    stop(
      "v_facet_wrap(): facets are not supported yet with this type of chart: ",
      paste(unsupported, collapse = ", "), ".",
      call. = FALSE
    )
  }
  data <- get_data(vc, NULL)
  facets_values <- get_facets_values(data, facets)
  n <- length(unique(facets_values$facet_id))
  dims <- get_facets_dims(n, nrow = nrow, ncol = ncol)
  mat <- matrix(
    data = seq_len(n)[seq_len(dims$nrow * dims$ncol)],
    nrow = dims$nrow,
    ncol = dims$ncol,
    byrow = TRUE
  )
  polar <- any(c("radar", "rose") %in% vc$x$type)
  has_axis <- function(position) {
    !polar && length(get_axes_index(vc, position)) > 0
  }
  # ID of series are modified to be unique in each panel
  series_ids <- vapply(vc$x$specs$series, function(x) x$id %||% NA_character_, character(1))
  vc$x$specs$legends <- lapply(vc$x$specs$legends, function(legend) {
    index <- match(legend$seriesId, series_ids)
    if (length(index) == 1 && !is.na(index))
      legend$seriesId <- as.list(paste0("serie_", seq_len(n), "_", index))
    legend
  })
  vc$x$specs$layout <- create_layout(
    ncol = dims$ncol,
    nrow = dims$nrow,
    title = !is.null(vc$x$specs$title),
    axe_x = has_axis("bottom"),
    axe_y = has_axis("left"),
    polar = polar
  )
  if (!is.null(vc$x$specs$title))
    vc$x$specs$title$id <- "title" # used in layout
  vc$x$specs$region <- create_region(n)
  vc$x$specs$indicator <- create_indicator(facets_values, label_fun = labeller)
  free_x <- scales %in% c("free", "free_x")
  free_y <- scales %in% c("free", "free_y")
  data_ids <- vapply(vc$x$specs$data, `[[`, FUN.VALUE = character(1), "id")
  panels_data <- create_facet_data(vc, facet = facets_values, data = data)
  if (polar) {
    facet_scales <- list(
      create_facet_scale(vc, "angle", "axe_angle_", free = free_x),
      create_facet_scale(vc, "radius", "axe_radius_", free = free_y)
    )
  } else {
    facet_scales <- list(
      create_facet_scale(vc, "bottom", "axe_x_", free = free_x),
      create_facet_scale(vc, "left", "axe_y_", free = free_y)
    )
  }
  facet_scales <- dropNulls(facet_scales)
  layers_data <- lapply(vc$x$specs$data, `[[`, "values")
  vc$x$specs$series <- create_facet_series(vc, facet = facets_values)
  vc$x$specs$data <- panels_data
  axes <- lapply(facet_scales, function(scale) {
    create_facet_axes(
      vc,
      scale = scale,
      # all data of a layer for categories, to keep their order
      values = if (scale$discrete) layers_data else lapply(panels_data, `[[`, "values"),
      n = n,
      labels = switch(
        scale$position,
        "bottom" = if (free_x) seq_len(n) else get_last_row(mat),
        "left" = if (free_y) seq_len(n) else mat[, 1],
        seq_len(n)
      )
    )
  })
  vc$x$specs$axes <- unlist(axes, recursive = FALSE)
  # used by v_proxy_data() to update the panels
  vc$x$facets <- list(
    keys = as.list(get_facets_keys(facets_values)),
    dataIds = as.list(data_ids),
    scales = lapply(Filter(function(scale) !scale$free, facet_scales), function(scale) {
      scale$layers <- lapply(scale$layers, function(layer) {
        layer$fields <- as.list(layer$fields)
        layer
      })
      scale
    })
  )
  return(vc)
}


# Add rows below the panels for the legends, done when rendering the chart
#  since legends can be modified after v_facet_wrap()
place_facet_legends <- function(widget) {
  if (is.null(widget$x$facets))
    return(widget)
  for (i in seq_along(widget$x$specs$legends)) {
    legend <- widget$x$specs$legends[[i]]
    if (isFALSE(legend$visible))
      next
    legend$id <- legend$id %||% paste0("legend_", i)
    legend$orient <- "bottom"
    widget$x$specs$legends[[i]] <- legend
    layout <- widget$x$specs$layout
    layout$elements <- c(
      layout$elements,
      list(list(modelId = legend$id, col = 0, row = layout$row, colSpan = layout$col))
    )
    layout$row <- layout$row + 1
    widget$x$specs$layout <- layout
  }
  return(widget)
}


# Rose and funnel are defined as a whole chart:
#  move their options in a series to be able to repeat it in each panel
chart_as_series <- function(vc) {
  specs <- vc$x$specs
  keep <- c(
    "type", "data", "color", "axes", "legends", "title", "tooltip", "theme", "crosshair",
    "background", "padding", "width", "height", "brush", "animation"
  )
  options <- setdiff(names(specs), keep)
  serie <- c(list(type = specs$type), specs[options])
  specs[options] <- NULL
  specs$type <- "common"
  specs$series <- list(serie)
  if (identical(serie$type, "rose") && is.null(specs$axes)) {
    hidden <- list(visible = FALSE)
    specs$axes <- list(
      list(orient = "angle", type = "band", bandPosition = 0.5,
           domainLine = hidden, grid = hidden, label = hidden, tick = hidden),
      list(orient = "radius", type = "linear",
           domainLine = hidden, grid = hidden, label = hidden, tick = hidden)
    )
  }
  vc$x$specs <- specs
  return(vc)
}



create_layout <- function(ncol,
                          nrow,
                          title = FALSE,
                          axe_x = TRUE,
                          axe_y = TRUE,
                          polar = FALSE) {
  
  create_matrix <- function(data, byrow) {
    matrix(data = data, nrow = nrow, ncol = ncol, byrow = byrow)
  }
  
  n <- ncol * nrow
  
  # each facet uses (1 + axe_y) columns: [y axis] chart
  # and (2 + axe_x) rows: indicator, chart, [x axis]
  n_col_facet <- 1 + axe_y
  n_row_facet <- 2 + axe_x

  mat <- matrix(data = seq_len(n), nrow = nrow, ncol = ncol, byrow = TRUE)
  mat_axe_y_col <- create_matrix(rep(0 + ((seq_len(ncol) - 1) * n_col_facet), rep = nrow), TRUE)
  mat_axe_y_row <- create_matrix(rep(1 + ((seq_len(nrow) - 1) * n_row_facet), rep = ncol), FALSE) + title
  mat_axe_x_col <- create_matrix(rep(axe_y + ((seq_len(ncol) - 1) * n_col_facet), rep = nrow), TRUE)
  mat_axe_x_row <- create_matrix(rep(2 + ((seq_len(nrow) - 1) * n_row_facet), rep = ncol), FALSE) + title
  mat_chart_col <- create_matrix(rep(axe_y + ((seq_len(ncol) - 1) * n_col_facet), rep = nrow), TRUE)
  mat_chart_row <- create_matrix(rep(1 + ((seq_len(nrow) - 1) * n_row_facet), rep = ncol), FALSE) + title
  mat_ind_col <- create_matrix(rep(0 + ((seq_len(ncol) - 1) * n_col_facet), rep = nrow), TRUE)
  mat_ind_row <- create_matrix(rep(0 + ((seq_len(nrow) - 1) * n_row_facet), rep = ncol), FALSE) + title

  list(
    type = "grid",
    col = ncol * n_col_facet,
    row = nrow * n_row_facet + title,
    rowHeight = lapply(
      X = title + (seq_len(nrow) - 1) * (2 + axe_x),
      FUN = function(index) {
        list(index = index, size = 30)
      }
    ),
    elements = c(
      if (title) {
        list(list(modelId = "title", col = 0, row = 0, colSpan = ncol * n_col_facet))
      },
      if (polar) {
        # same position as the panels
        lapply(
          X = c(paste0("axe_angle_", seq_len(n)), paste0("axe_radius_", seq_len(n))),
          FUN = function(id) {
            num <- as.integer(sub(".*_", "", id))
            list(
              modelId = id,
              col = (num - 1) %% ncol,
              row = ((num - 1) %/% ncol) * n_row_facet + 1 + title
            )
          }
        )
      },
      if (isTRUE(axe_y)) {
        lapply(
          X = seq_len(n),
          FUN = function(num) {
            mat_num <- which(mat == num, arr.ind = TRUE, useNames = FALSE)
            i <- mat_num[1, 1]
            j <- mat_num[1, 2]
            list(
              modelId = paste0("axe_y_", num),
              col = mat_axe_y_col[i, j],
              row = mat_axe_y_row[i, j]
            )
          }
        )
      },
      if (isTRUE(axe_x)) {
        lapply(
          X = seq_len(n),
          FUN = function(num) {
            mat_num <- which(mat == num, arr.ind = TRUE, useNames = FALSE)
            i <- mat_num[1, 1]
            j <- mat_num[1, 2]
            list(
              modelId = paste0("axe_x_", num),
              col = mat_axe_x_col[i, j],
              row = mat_axe_x_row[i, j]
            )
          }
        )
      },
      lapply(
        X = seq_len(n),
        FUN = function(num) {
          mat_num <- which(mat == num, arr.ind = TRUE, useNames = FALSE)
          i <- mat_num[1, 1]
          j <- mat_num[1, 2]
          list(
            modelId = paste0("chart_", num),
            col = mat_chart_col[i, j],
            row = mat_chart_row[i, j]
          )
        }
      ),
      lapply(
        X = seq_len(n),
        FUN = function(num) {
          mat_num <- which(mat == num, arr.ind = TRUE, useNames = FALSE)
          i <- mat_num[1, 1]
          j <- mat_num[1, 2]
          list(
            modelId = paste0("indicator_", num),
            col = mat_ind_col[i, j],
            row = mat_ind_row[i, j],
            colSpan = n_col_facet
          )
        }
      )
    )
  )
}


create_region <- function(n) {
  c(
    lapply(
      X = seq_len(n),
      FUN = function(i) {
        list(id = paste0("chart_", i))
      }
    ),
    lapply(
      X = seq_len(n),
      FUN = function(i) {
        list(id = paste0("indicator_", i))
      }
    )
  )
}


create_facet_data <- function(vc, facet, data) {
  list_data <- lapply(
    X = seq_along(vc$x$specs$data),
    FUN = function(i) {
      values <- vc$x$specs$data[[i]]$values
      if (!is.data.frame(values) || !identical(attr(values, "source"), data)) {
        stop(
          "v_facet_wrap(): all layers must use the data of the chart, ",
          "layers with their own data or computed data (e.g. v_hist(), v_smooth(), v_boxplot()) ",
          "are not supported yet.",
          call. = FALSE
        )
      }
      attr(values, "source") <- NULL
      # some rows can have been removed from the data of the layer (missing values)
      rows <- as.integer(rownames(values))
      lapply(
        X = seq_len(max(facet$facet_id)),
        FUN = function(id) {
          list(
            id = paste0("data_", id, "_", i),
            name = paste(get_facet_name(facet, id), collapse = ", "),
            values = values[facet$facet_id[rows] == id, , drop = FALSE]
          )
        }
      )
    }
  )
  Reduce(f = "c", list_data)
}



create_facet_series <- function(vc, facet) {
  list_data <- lapply(
    X = seq_len(max(facet$facet_id)),
    FUN = function(id) {
      serie <- vc$x$specs$series
      lapply(
        X = seq_along(serie),
        FUN = function(i) {
          this <- serie[[i]]
          this$id <- paste0("serie_", id, "_", i)
          this$dataId <- paste0("data_", id, "_", i)
          this$regionId <- paste0("chart_", id)
          return(this)
        }
      )
    }
  )
  Reduce(f = "c", list_data)
}


create_indicator <- function(facet, label_fun = ggplot2::label_value) {
  lapply(
    X = seq_len(max(facet$facet_id)),
    FUN = function(id) {
      value <- get_facet_name(facet, id, use_names = TRUE)
      value <- label_fun(value)
      regionId <- paste0("indicator_", id)
      if (is.null(value) || all(is.na(value))) {
        return(list(regionId = regionId, visible = FALSE))
      }
      list(
        regionId = regionId,
        visible = TRUE,
        content = list(
          style = list(
            text = unname(value),
            textAlign = "center",
            fontSize = 16
          )
        )
      )
    }
  )
}



# Description of an axis repeated in each panel, with what is needed to get
#  the values displayed on it. Also used in JavaScript when data is updated with a proxy.
create_facet_scale <- function(vc, position, prefix, free) {
  index <- get_axes_index(vc, position = position)
  if (length(index) < 1)
    return(NULL)
  type <- vc$x$specs$axes[[index[1]]]$type %||% "band"
  if (identical(position, "radius"))
    type <- "linear"
  aesthetics <- if (position %in% c("angle", "radius")) {
    if (position == "angle") "x" else "y"
  } else {
    position_aesthetics(vc, position)
  }
  list(
    position = position,
    prefix = prefix,
    free = free,
    discrete = type %in% c("band", "point"),
    layers = lapply(vc$x$specs$series, function(serie) {
      list(
        fields = aesthetics,
        by = if (aesthetics[1] == "x") "y" else "x",
        stack = isTRUE(serie$stack) && aesthetics[1] == "y",
        percent = isTRUE(serie$percent) && aesthetics[1] == "y",
        cumulative = identical(serie$type, "waterfall") && aesthetics[1] == "y"
      )
    })
  )
}


# Limits for axes with same scale in all panels: all categories for
#  discrete axes, range of values otherwise
get_facet_limits <- function(scale, values) {
  n_layers <- length(scale$layers)
  n <- length(values) / n_layers
  limits <- lapply(seq_along(values), function(i) {
    layer <- scale$layers[[(i - 1) %/% n + 1]]
    data <- values[[i]]
    if (layer$percent)
      return(c(0, 1))
    x <- unlist(lapply(intersect(layer$fields, names(data)), function(field) data[[field]]))
    if (scale$discrete || !is.numeric(x))
      return(unique(x))
    if (layer$cumulative)
      x <- cumsum(c(0, ifelse(is.na(x), 0, x)))
    if (layer$stack) {
      by <- as.character(data[[layer$by]])
      x <- c(tapply(pmax(x, 0), by, sum, na.rm = TRUE), tapply(pmin(x, 0), by, sum, na.rm = TRUE))
    }
    x <- x[is.finite(x)]
    if (length(x) > 0) range(x)
  })
  limits <- unlist(limits, use.names = FALSE)
  if (scale$discrete)
    return(unique(limits[!is.na(limits)]))
  if (length(limits) < 1 || !is.numeric(limits))
    return(NULL)
  scales::expand_range(range(limits), mul = 0.05, add = 0)
}


create_facet_axes <- function(vc, scale, values, n, labels = seq_len(n)) {
  axe <- vc$x$specs$axes[[get_axes_index(vc, position = scale$position)[1]]]
  polar <- scale$position %in% c("angle", "radius")
  if (!scale$free) {
    limits <- get_facet_limits(scale, values)
    if (scale$discrete) {
      if (is.null(axe[["domain"]]))
        axe[["domain"]] <- as.list(limits)
    } else if (!is.null(limits)) {
      axe$softMin <- limits[1]
      axe$softMax <- limits[2]
    }
  }
  lapply(
    X = seq_len(n),
    FUN = function(id) {
      this <- axe
      this$id <- paste0(scale$prefix, id)
      this$regionId <- paste0("chart_", id)
      if (polar) {
        # polar axes use the position of their panel: they must be placed after it
        this$layoutType <- "region"
        this$layoutLevel <- -1
        return(this)
      }
      this$label$visible <- id %in% labels
      this$domainLine$visible <- id %in% labels
      if (identical(scale$position, "bottom")) {
        this$minHeight <- ifelse(scale$free, 30, 20)
      } else {
        this$minWidth <- ifelse(scale$free, 35, 20)
      }
      return(this)
    }
  )
}



get_facets_dims <- function(n, nrow = NULL, ncol = NULL) {
  if (is.null(nrow) & !is.null(ncol))
    nrow <- ceiling(n / ncol)
  if (!is.null(nrow) & is.null(ncol))
    ncol <- ceiling(n / nrow)
  if (is.null(nrow) & is.null(ncol)) {
    if (n %% 3 < 1) {
      ncol <- 3
      nrow <- ceiling(n / ncol)
    } else {
      ncol <- 2
      nrow <- ceiling(n / ncol)
    }
  }
  if (nrow * ncol < n) {
    stop(
      "v_facet_wrap(): ", n, " panels are needed, but `nrow` and `ncol` only provide ",
      nrow * ncol, ".",
      call. = FALSE
    )
  }
  list(nrow = nrow, ncol = ncol)
}


#' @importFrom rlang as_label
get_facets_values <- function(data, facets) {
  facet_data <- lapply(facets, eval_tidy, data = data)
  names(facet_data) <- vapply(facets, as_label, FUN.VALUE = character(1))
  facet_data <- as.data.frame(facet_data, check.names = FALSE, optional = TRUE)
  # order of the panels: levels of the first variable, then of the second one, ...
  codes <- lapply(facet_data, function(x) {
    as.integer(addNA(as.factor(x), ifany = TRUE))
  })
  key <- do.call(paste, unname(codes))
  first <- which(!duplicated(key))
  first <- first[do.call(order, unname(rev(lapply(codes, `[`, first))))]
  facet_data[] <- lapply(facet_data, function(x) {
    if (is.factor(x) || inherits(x, c("Date", "POSIXt")))
      x <- as.character(x)
    if (anyNA(x)) {
      x <- as.character(x)
      x[is.na(x)] <- "NA"
    }
    x
  })
  facet_data$facet_id <- match(key, key[first])
  return(facet_data)
}

#' @importFrom utils head
get_facet_name <- function(facet, id, use_names = FALSE) {
  unlist(head(facet[facet$facet_id == id, -ncol(facet), drop = FALSE], 1), use.names = use_names)
}

# Identify panels by values of the faceting variables
get_facets_keys <- function(facet) {
  first <- match(seq_len(max(facet$facet_id)), facet$facet_id)
  variables <- lapply(facet[first, -ncol(facet), drop = FALSE], as.character)
  do.call(paste, c(unname(variables), list(sep = "\u001f")))
}


get_last_row <- function(mat) {
  apply(X = mat, MARGIN = 2, FUN = function(x) {
    x <- x[!is.na(x)]
    x[length(x)]
  })
}


