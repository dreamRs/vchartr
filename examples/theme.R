
library(vchartr)

chart <- subset(
  electricity_mix,
  country %in% c("Germany", "Brazil", "South Korea")
) %>%
  vchart() %>%
  v_bar(aes(country, generation, fill = source))

# Default appearance
chart

# Change background color
chart %>%
  v_theme(.backgroundColor = "#2F2E2F")

# Change default color palette
chart %>%
  v_theme(
    .colorPalette = palette.colors(n = 8, palette = "Okabe-Ito")[-1]
  )

# Axis grid color
chart %>%
  v_theme(.axisGridColor = "red")
# same as
chart %>%
  v_theme(
    component = list(
      axis = list(
        grid = list(
          style = list(
            # lineWidth = 3, # but more options available
            stroke = "red"
          )
        )
      )
    )
  )
# see https://www.unpkg.com/@visactor/vchart-theme@1.11.6/public/light.json
# for all possibilities


# Change fonts
chart %>%
  v_theme(
    fontFamily = "Georgia, serif",
    token = list(l5FontSize = 13)
  )

# Style axes, legend and tooltip
chart %>%
  v_theme(
    component = list(
      axis = list(
        domainLine = list(visible = FALSE),
        grid = list(style = list(lineDash = list(2, 2)))
      ),
      discreteLegend = list(
        orient = "top",
        item = list(shape = list(style = list(symbolType = "circle")))
      ),
      tooltip = list(
        panel = list(backgroundColor = "#2E3440"),
        titleLabel = list(fontColor = "#ECEFF4"),
        keyLabel = list(fontColor = "#D8DEE9"),
        valueLabel = list(fontColor = "#EBCB8B")
      )
    )
  )

# Style of bars
chart %>%
  v_theme(
    markByName = list(
      bar = list(style = list(cornerRadius = 5))
    )
  )

# Create a reusable theme
my_theme <- function(vc) {
  v_theme(
    vc,
    .colorPalette = c("#264653", "#2A9D8F", "#8AB17D", "#E9C46A", "#F4A261", "#E76F51", "#9C6644"),
    .backgroundColor = "#FAF7F0",
    fontFamily = "Georgia, serif"
  )
}
chart %>% my_theme()

