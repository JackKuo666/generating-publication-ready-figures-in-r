#' Quick Start Guide for Publication-Ready Figures
#'
#' Run this script to see the basic functionality

# Load required packages
library(ggplot2)

# Source the themes
source("R/publication_themes.R")

# Create a simple example plot
p <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 2.5, alpha = 0.8) +
  labs(
    x = "Weight (tons)",
    y = "Fuel Efficiency (mpg)",
    color = "Cylinders"
  )

# ============================================================================
# Try different journal themes
# ============================================================================

# Nature style
p_nature <- p +
  scale_color_nature() +
  theme_nature(base_size = 8)

# Science style
p_science <- p +
  scale_color_nature() +
  theme_science(base_size = 7)

# Colorblind-safe
p_colorblind <- p +
  scale_color_okabe_ito() +
  theme_colorblind(base_size = 10)

# ============================================================================
# Display the plots
# ============================================================================

library(patchwork)

combined <- p_nature | p_science | p_colorblind
print(combined)

# ============================================================================
# Export examples
# ============================================================================

# Nature single column (89mm = 3.5 inches)
export_publication(
  p_nature,
  "quick_start_nature.pdf",
  width = 3.5,
  height = 3,
  dpi = 300
)

# Science single column (57mm = 2.25 inches)
export_publication(
  p_science,
  "quick_start_science.pdf",
  width = 2.25,
  height = 2,
  dpi = 300
)

# Colorblind-safe figure
export_publication(
  p_colorblind,
  "quick_start_colorblind.pdf",
  width = 5,
  height = 4,
  dpi = 300
)

cat("✓ Quick start examples completed!\n")
cat("✓ Check for generated PDF files:\n")
cat("  - quick_start_nature.pdf\n")
cat("  - quick_start_science.pdf\n")
cat("  - quick_start_colorblind.pdf\n")
