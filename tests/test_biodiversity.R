
# Ecological Biodiversity Toolkit
# Automated Biodiversity Tests
# Author: David Kodjo Mensah
# License: MIT

source("scripts/biodiversity_indices.R")

# Test 1: Species richness
result <- biodiversity_indices(c(10, 20, 30))
stopifnot(result$Species_Richness == 3)

# Test 2: Shannon diversity
result <- biodiversity_indices(c(10, 10, 10))
stopifnot(abs(result$Shannon_Index - log(3)) < 1e-8)

# Test 3: Simpson diversity
stopifnot(abs(result$Simpson_Index - 2/3) < 1e-8)

# Test 4: Pielou's evenness
stopifnot(abs(result$Pielou_Evenness - 1) < 1e-8)

# Test 5: Relative abundance
stopifnot(abs(sum(result$Relative_Abundance) - 1) < 1e-8)

# Test 6: Single species
result <- biodiversity_indices(c(100))
stopifnot(result$Species_Richness == 1)
stopifnot(result$Shannon_Index == 0)
stopifnot(result$Simpson_Index == 0)
stopifnot(is.na(result$Pielou_Evenness))

# Test 7: Zero abundance handling
result <- biodiversity_indices(c(10, 0, 20))
stopifnot(result$Species_Richness == 2)

# Test 8: Invalid data handling
invalid_inputs <- list(
  c(-1, 10),
  c(0, 0),
  c(NA, 10),
  c(Inf, 10)
)

for (x in invalid_inputs) {
  result <- try(biodiversity_indices(x), silent = TRUE)
  stopifnot(inherits(result, "try-error"))
}

# Test 9: Dataset validation
data <- read.csv("data/grass_species_abundance.csv")

stopifnot(all(c(
  "Species", "Habitat", "Quadrat", "Abundance"
) %in% names(data)))

stopifnot(all(is.finite(data$Abundance)))
stopifnot(all(data$Abundance >= 0))

message("All biodiversity tests passed successfully.")
