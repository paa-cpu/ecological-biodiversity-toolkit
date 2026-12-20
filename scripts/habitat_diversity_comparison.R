
# Ecological Biodiversity Toolkit
# Habitat Diversity Comparison
# Author: David Kodjo Mensah
# Institution: KNUST, Ghana
# License: MIT

# Run from the repository root directory

# Load biodiversity functions
source("scripts/biodiversity_indices.R")

# Load ecological dataset
data <- read.csv("data/grass_species_abundance.csv")

# Validate dataset
required_columns <- c("Species", "Habitat", "Abundance")

if (!all(required_columns %in% names(data))) {
  stop("Dataset is missing required columns.")
}

# Aggregate abundance by habitat and species
community <- xtabs(
  Abundance ~ Habitat + Species,
  data = data
)

# Calculate diversity indices for each habitat
results <- do.call(rbind, lapply(
  rownames(community),
  function(habitat) {

    abundance <- community[habitat, ]
    indices <- biodiversity_indices(abundance)

    data.frame(
      Habitat = habitat,
      Total_Abundance = sum(abundance),
      Species_Richness = indices$Species_Richness,
      Shannon_Index = indices$Shannon_Index,
      Simpson_Index = indices$Simpson_Index,
      Pielou_Evenness = indices$Pielou_Evenness
    )
  }
))

# Display results
print(results)

# Create output directory
dir.create("outputs", showWarnings = FALSE)

# Export results
write.csv(
  results,
  "outputs/habitat_diversity_results.csv",
  row.names = FALSE
)

# Install ggplot2 if required
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  install.packages("ggplot2")
}

library(ggplot2)

# Shannon diversity comparison
p1 <- ggplot(results, aes(
  x = Habitat,
  y = Shannon_Index,
  fill = Habitat
)) +
  geom_col() +
  labs(
    title = "Shannon Diversity Across Habitats",
    x = "Habitat Type",
    y = "Shannon Diversity Index"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# Species richness comparison
p2 <- ggplot(results, aes(
  x = Habitat,
  y = Species_Richness,
  fill = Habitat
)) +
  geom_col() +
  labs(
    title = "Species Richness Across Habitats",
    x = "Habitat Type",
    y = "Species Richness"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# Display graphs
print(p1)
print(p2)

# Export graphs
ggsave(
  "outputs/shannon_comparison.png",
  p1, width = 10, height = 6, dpi = 300
)

ggsave(
  "outputs/richness_comparison.png",
  p2, width = 10, height = 6, dpi = 300
)

message("Habitat diversity comparison completed.")
