library(vchartr)

# Bar chart: grid is drawn over the bars
subset(electricity_mix, country == "France") %>%
  vchart() %>%
  v_bar(aes(source, generation)) %>%
  v_labs(title = "Electricity generation", subtitle = "France, 2023, in TWh") %>%
  v_theme_tufte()

# Scatter plot: axes are limited to the range of data
vchart(mtcars) %>%
  v_scatter(aes(wt, mpg)) %>%
  v_range_frame() %>%
  v_theme_tufte()

# Line chart, with a white background
vchart(temperatures) %>%
  v_line(aes(date, average)) %>%
  v_range_frame() %>%
  v_theme_tufte(background = "#FFFFFF")

# Small multiples
vchart(ggplot2::mpg) %>%
  v_scatter(aes(displ, hwy)) %>%
  v_facet_wrap(vars(drv), ncol = 3) %>%
  v_theme_tufte()
