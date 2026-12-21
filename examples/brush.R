library(vchartr)

# Select points with the mouse
vchart(palmerpenguins::penguins) %>%
  v_scatter(aes(bill_length_mm, bill_depth_mm, color = species)) %>%
  v_specs_brush()

# Select a range on x axis
vchart(palmerpenguins::penguins) %>%
  v_scatter(aes(bill_length_mm, bill_depth_mm, color = species)) %>%
  v_specs_brush(type = "x")
