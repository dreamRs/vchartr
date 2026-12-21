library(vchartr)

# Rose Chart
vchart(meteo_paris) %>%
  v_rose(aes(month, precipitation))

# With a hole in the middle
vchart(meteo_paris) %>%
  v_rose(aes(month, sunshine_hours), innerRadius = 0.2)

# Stacked
electricity <- subset(world_electricity, type == "detail" & year >= 2010)
vchart(electricity) %>%
  v_rose(aes(year, generation, fill = source))
