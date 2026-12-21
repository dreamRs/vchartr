library(vchartr)

conversion <- data.frame(
  step = c("Visits", "Product page", "Add to cart", "Checkout", "Purchase"),
  users = c(12000, 7400, 3100, 1800, 1250)
)

# Funnel Chart
vchart(conversion) %>%
  v_funnel(aes(step, users))

# With conversion rates between levels
vchart(conversion) %>%
  v_funnel(aes(step, users), transform = TRUE)

# Rectangles, horizontal
vchart(conversion) %>%
  v_funnel(aes(step, users), shape = "rect", orient = "left")
