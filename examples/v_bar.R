
library(vchartr)

# Classic Bar Chart
vchart(top_generation) %>% 
  v_bar(aes(country, electricity_generation))

# Horizontal Bar Chart
vchart(top_generation) %>% 
  v_bar(aes(country, electricity_generation), direction = "horizontal")

# Grouped Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source))

# Horizontal Grouped Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source), direction = "horizontal")

# Stacked Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source), stack = TRUE)

# Percentage Stacked Bar Chart
vchart(subset(world_electricity, type == "total")) %>% 
  v_bar(aes(year, generation, fill = source), stack = TRUE, percent = TRUE)


# Range Bar Chart: bars between two values
vchart(meteo_paris) %>%
  v_bar(aes(month, ymin = temperature_min, ymax = temperature_max))

# Gantt chart: dates on value axis, horizontal bars
tasks <- data.frame(
  task = c("Specifications", "Development", "Tests", "Documentation", "Release"),
  start = as.Date(c("2025-01-06", "2025-01-27", "2025-03-10", "2025-03-17", "2025-04-07")),
  end = as.Date(c("2025-01-24", "2025-03-14", "2025-04-04", "2025-04-04", "2025-04-11")),
  team = c("Product", "Dev", "QA", "Product", "Dev")
)
vchart(tasks) %>%
  v_bar(
    aes(task, ymin = start, ymax = end, fill = team),
    direction = "horizontal"
  ) %>%
  v_scale_y_discrete(inverse = TRUE)
