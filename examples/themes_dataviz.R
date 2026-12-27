library(vchartr)

chart <- subset(co2_emissions, country %in% c("China", "India", "United States")) %>%
  vchart() %>%
  v_line(aes(year, co2_per_capita, color = country)) %>%
  v_labs(title = "CO2 emissions per capita", subtitle = "In tonnes per person")

chart %>% v_theme_economist()
chart %>% v_theme_ft()
chart %>% v_theme_538()
chart %>% v_theme_wsj()
chart %>% v_theme_ggplot2()
chart %>% v_theme_few()
chart %>% v_theme_dubois()
chart %>% v_theme_okabe_ito()

# Modify an option of the theme
chart %>% v_theme_ft(.backgroundColor = "#FFFFFF")
