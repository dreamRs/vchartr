library(vchartr)

# Liquid Chart
vchart() %>%
  v_liquid(aes(y = 0.65))

# Other shapes
vchart() %>%
  v_liquid(aes(y = 0.42), shape = "drop")

vchart() %>%
  v_liquid(aes(y = 0.8), shape = "rect", label = "80% of target")

# Custom colors
vchart() %>%
  v_liquid(
    aes(y = 0.3),
    liquid = list(style = list(fill = "#27AE60")),
    liquidOutline = list(style = list(stroke = "#27AE60"))
  )
