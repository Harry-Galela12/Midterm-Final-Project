install.packages("palmerpenguins")
library(palmerpenguins)
library(ggplot2)


head(penguins)

library(palmerpenguins)
library(ggplot2)

penguin_clean <- na.omit(penguins[, c("species", "body_mass_g", "sex")])

penguin_plot <- ggplot(data = penguin_clean, aes(x = species, y = body_mass_g, fill = species)) +
  
  
  geom_violin(alpha = 0.7, color = "black", trim = FALSE) +
  
  geom_boxplot(width = 0.2, fill = "white", alpha = 0.5, outlier.shape = NA, color = "black") +
  
  
  facet_wrap(~species, scales = "free_x") +
  
  
  scale_fill_manual(values = c("Adelie" = "#48d424", "Chinstrap" = "#A6761D", "Gentoo" = "#1F77B4")) +
  
  
  labs(
    title = "Physiological Variations Across Antarctic Penguin Species",
    subtitle = "Analysis of Body Mass Distribution using Layered Violin and Boxplots",
    x = "Penguin Species",
    y = "Body Mass (g)",
    fill = "Species"
  ) +
  
  
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5, size = 16),
    plot.subtitle = element_text(style = "italic", hjust = 0.5, color = "gray30"),
    legend.position = "none", # Legend is redundant since x-axis and facets label the species
    strip.background = element_rect(fill = "#f0f0f0", color = "darkgray"),
    strip.text = element_text(face = "bold", size = 12),
    panel.grid.major.x = element_blank() 
  )


print(penguin_plot)


ggsave(
  filename = "penguin_distribution.png",
  plot = penguin_plot,
  width = 10,
  height = 6,
  dpi = 300
)