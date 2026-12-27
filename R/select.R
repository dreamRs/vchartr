
v_default_select <- function(vc,
                             mapdata,
                             data_id,
                             fun_values = identity,
                             ...) {
  choices <- split_values(mapdata, "select")
  # with a player, each choice has its own frames
  player <- if (has_player(mapdata)) {
    lapply(choices, player_frames, data_id = data_id, fun_values = fun_values, ...)
  }
  if (!is.null(player))
    choices <- lapply(choices, function(dat) split_values(dat, "player")[[1]])
  vc$x$select <- dropNulls(list(
    dataId = data_id,
    data = lapply(choices, fun_values, ...),
    player = player,
    config = list(
      data = lapply(
        X = names(choices),
        FUN = function(x) {
          list(text = x, value = x)
        }
      )
    )
  ))
  return(vc)
}
