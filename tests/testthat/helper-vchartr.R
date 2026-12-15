
# Retrieve an axis by its orientation
get_axis <- function(vc, orient) {
  axes <- vc$x$specs$axes
  index <- which(vapply(axes, function(x) identical(x$orient, orient), logical(1)))
  if (length(index) < 1)
    return(NULL)
  axes[[index[1]]]
}

# Serialize widget's data as htmlwidgets does when rendering
widget_json <- function(vc) {
  as.character(htmlwidgets:::toJSON(htmlwidgets:::createPayload(vc)))
}

# Check recursively that no list has duplicated names
has_duplicated_names <- function(x) {
  if (!is.list(x))
    return(FALSE)
  nms <- names(x)
  nms <- nms[!is.na(nms) & nzchar(nms)]
  if (anyDuplicated(nms) > 0)
    return(TRUE)
  any(vapply(x, has_duplicated_names, logical(1)))
}

dates_df <- function(n = 100) {
  data.frame(
    date = as.Date("2024-01-01") + seq_len(n) - 1,
    value = seq_len(n)
  )
}

datetime_df <- function(n = 48) {
  data.frame(
    time = as.POSIXct("2024-01-01", tz = "UTC") + 3600 * (seq_len(n) - 1),
    value = seq_len(n)
  )
}
