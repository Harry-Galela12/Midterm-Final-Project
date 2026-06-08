library(palmerpenguins)
library(ggplot2)
library(dplyr) 
penguins_clean <- penguins %>%
  filter(!is.na(flipper_length_mm), 
         !is.na(bill_length_mm), 
         !is.na(species), 
         !is.na(island))


correlation_plot <- ggplot(data = penguins_clean, 
                           aes(x = flipper_length_mm, y = bill_length_mm)) +
  

  geom_point(aes(color = species, shape = island), size = 3, alpha = 0.8) +
  
  
  geom_smooth(method = "lm", color = "black", se = TRUE, linetype = "dashed", linewidth = 1) +
  
  
  scale_color_manual(values = c("Adelie" = "#FF7F0E", "Chinstrap" = "#A6761D", "Gentoo" = "#1F77B4")) +
  
  labs(
    title = "Biometric Correlations Across Marine Wildlife Habitats",
    subtitle = "Linear Relationship Between Flipper Length and Bill Length by Species and Island",
    x = "Flipper Length (mm)",
    y = "Bill Length (mm)",
    color = "Penguin Species",
    shape = "Island Habitat"
  ) +
  
  theme_bw(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    legend.position = "right",
    panel.grid.minor = element_blank()
  )

print(correlation_plot)


ggsave(
  filename = "penguin_correlation.png",
  plot = correlation_plot,
  width = 10,
  height = 6,
  dpi = 300
)
