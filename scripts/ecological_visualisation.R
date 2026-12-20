
# Ecological Biodiversity Toolkit
# Ecological Data Visualisation
# Author: David Kodjo Mensah
# Institution: KNUST, Ghana
# License: MIT

# Run from the repository root directory

# Install ggplot2 if required
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  install.packages("ggplot2")
}

library(ggplot2)

# Load ecological dataset
data <- read.csv("data/grass_species_abundance.csv")

# Create output directory
dir.create("outputs", showWarnings = FALSE)

# 1. Species abundance
p1 <- ggplot(data, aes(x = Species, y = Abundance,
                      fill = Species)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Grass Species Abundance",
    x = "Species",
    y = "Total Abundance"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# 2. Habitat abundance
p2 <- ggplot(data, aes(x = Habitat, y = Abundance,
                      fill = Habitat)) +
  geom_col() +
  labs(
    title = "Grass Abundance Across Habitats",
    x = "Habitat Type",
    y = "Total Abundance"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# 3. Species composition across habitats
p3 <- ggplot(data, aes(x = Habitat, y = Abundance,
                      fill = Species)) +
  geom_col(position = "fill") +
  labs(
    title = "Species Composition Across Habitats",
    x = "Habitat Type",
    y = "Proportional Abundance"
  ) +
  theme_minimal()

# 4. Species distribution heatmap
p4 <- ggplot(data, aes(x = Habitat, y = Species,
                      fill = Abundance)) +
  geom_tile(color = "white") +
  scale_fill_gradient(low = "lightyellow",
                      high = "darkgreen") +
  labs(
    title = "Grass Species Distribution Heatmap",
    x = "Habitat Type",
    y = "Species"
  ) +
  theme_minimal()

# Display graphs
print(p1)
print(p2)
print(p3)
print(p4)

# Export high-resolution graphs
ggsave("outputs/species_abundance.png",
       p1, width = 10, height = 6, dpi = 300)

ggsave("outputs/habitat_abundance.png",
       p2, width = 10, height = 6, dpi = 300)

ggsave("outputs/species_composition.png",
       p3, width = 10, height = 6, dpi = 300)

ggsave("outputs/species_heatmap.png",
       p4, width = 10, height = 6, dpi = 300)

message("Ecological visualisations generated successfully.")
