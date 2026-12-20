
# Ecological Biodiversity Toolkit
# Author: David Kodjo Mensah
# Institution: KNUST, Ghana
# License: MIT

# Function to calculate biodiversity indices

biodiversity_indices <- function(abundance) {

  if (!is.numeric(abundance) ||
      any(!is.finite(abundance)) ||
      any(abundance < 0) ||
      sum(abundance) == 0) {
    stop("Provide valid, non-negative species abundances.")
  }

  abundance <- abundance[abundance > 0]

  # Species richness
  richness <- length(abundance)

  # Relative abundance
  p <- abundance / sum(abundance)

  # Shannon diversity index
  shannon <- -sum(p * log(p))

  # Simpson diversity index (1 - D)
  simpson <- 1 - sum(p^2)

  # Pielou's evenness
  evenness <- if (richness > 1) {
    shannon / log(richness)
  } else {
    NA_real_
  }

  return(list(
    Species_Richness = richness,
    Shannon_Index = shannon,
    Simpson_Index = simpson,
    Pielou_Evenness = evenness,
    Relative_Abundance = p
  ))
}

# Example grass species abundance data
# Synthetic data for demonstration only

grass_abundance <- c(
  "Cynodon dactylon" = 25,
  "Eleusine indica" = 18,
  "Imperata cylindrica" = 12,
  "Panicum maximum" = 30,
  "Paspalum conjugatum" = 15
)

# Run biodiversity analysis
results <- biodiversity_indices(grass_abundance)

# Display results
print(results)
