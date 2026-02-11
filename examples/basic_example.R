#' Publication-Ready Figures Example
#'
#' This script demonstrates how to transform basic ggplot2 charts
#' into publication-quality figures matching top journal styles.

# Load required packages
library(ggplot2)
library(patchwork)

# Source the publication themes
source("../R/publication_themes.R")

# Set up example data
set.seed(42)
data <- data.frame(
  group = rep(c("Control", "Treatment A", "Treatment B"), each = 30),
  value = c(rnorm(30, 10, 2), rnorm(30, 15, 2), rnorm(30, 12, 2)),
  time = rep(1:30, 3)
)

# ============================================================================
# Example 1: Basic scatter plot transformation
# ============================================================================

cat("=== Example 1: Scatter Plot ===\n\n")

# Original basic plot
p1_basic <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
  geom_point(size = 3)

print("Basic plot (before theme):")
print(p1_basic)

# Apply Nature theme
p1_nature <- ggplot(mtcars,
                    aes(x = wt, y = mpg,
                        color = factor(cyl))) +
  geom_point(size = 2.5, shape = 16, alpha = 0.8) +
  scale_color_nature() +
  labs(x = "Weight (tons)", y = "Fuel Efficiency (mpg)",
       color = "Cylinders") +
  theme_nature(base_size = 8)

print("Nature-style plot:")
print(p1_nature)

# Export
export_publication(p1_nature, "figure1_nature.pdf",
                   width = 3.5, height = 3)

# ============================================================================
# Example 2: Box plot for group comparison
# ============================================================================

cat("\n=== Example 2: Box Plot ===\n\n")

p2 <- ggplot(data, aes(x = group, y = value, fill = group)) +
  geom_boxplot(outlier.shape = NA, alpha = 0.8) +
  geom_point(position = position_jitter(width = 0.1),
             shape = 16, size = 1.5, alpha = 0.5) +
  scale_fill_nature() +
  labs(x = NULL, y = "Response Value", fill = "Group") +
  theme_science(base_size = 7) +
  theme(legend.position = "none",
        axis.text.x = element_text(angle = 45, hjust = 1))

print("Science-style box plot:")
print(p2)

export_publication(p2, "figure2_science.pdf",
                   width = 2.5, height = 2.5)

# ============================================================================
# Example 3: Line plot with error bars
# ============================================================================

cat("\n=== Example 3: Line Plot with Error Bars ===\n\n")

# Calculate summary statistics
library(dplyr)
data_summary <- data %>%
  group_by(group, time) %>%
  summarise(
    mean_val = mean(value),
    se_val = sd(value) / sqrt(n()),
    .groups = "drop"
  )

p3 <- ggplot(data_summary,
             aes(x = time, y = mean_val, color = group, group = group)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2, shape = 16) +
  geom_ribbon(aes(ymin = mean_val - se_val,
                  ymax = mean_val + se_val,
                  fill = group),
              alpha = 0.2, color = NA) +
  scale_color_nature() +
  scale_fill_nature() +
  labs(x = "Time", y = "Mean Response (±SE)",
       color = "Group", fill = "Group") +
  theme_nature(base_size = 8) +
  theme(legend.position = "bottom")

print("Nature-style line plot:")
print(p3)

export_publication(p3, "figure3_nature.pdf",
                   width = 5, height = 3.5)

# ============================================================================
# Example 4: Colorblind-safe plot
# ============================================================================

cat("\n=== Example 4: Colorblind-Safe Plot ===\n\n")

p4 <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(gear))) +
  geom_point(size = 2.5, shape = 16, alpha = 0.8) +
  scale_color_okabe_ito() +
  labs(x = "Weight (tons)", y = "Fuel Efficiency (mpg)",
       color = "Gears") +
  theme_colorblind(base_size = 10)

print("Colorblind-safe plot:")
print(p4)

export_publication(p4, "figure4_colorblind.pdf",
                   width = 5, height = 4)

# ============================================================================
# Example 5: Multi-panel figure
# ============================================================================

cat("\n=== Example 5: Multi-Panel Figure ===\n\n")

# Create individual panels
panel_a <- ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point(color = "#3B4992", size = 1.5, alpha = 0.7) +
  geom_smooth(method = "lm", color = "#EE0000", linewidth = 0.5,
              se = FALSE) +
  labs(x = "Weight", y = "MPG", title = NULL) +
  theme_nature(base_size = 7)

panel_b <- ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot(outlier.shape = NA, alpha = 0.8) +
  scale_fill_nature() +
  labs(x = "Cylinders", y = "MPG", fill = "Cyl", title = NULL) +
  theme_nature(base_size = 7) +
  theme(legend.position = "none")

panel_c <- ggplot(mtcars, aes(x = hp)) +
  geom_histogram(fill = "#008B45", color = "black", bins = 15) +
  labs(x = "Horsepower", y = "Count", title = NULL) +
  theme_nature(base_size = 7)

panel_d <- ggplot(mtcars, aes(x = factor(gear), fill = factor(gear))) +
  geom_bar() +
  scale_fill_nature() +
  labs(x = "Gears", y = "Count", fill = "Gear", title = NULL) +
  theme_nature(base_size = 7) +
  theme(legend.position = "none")

# Combine into multi-panel figure
fig5 <- figure_publication(
  panel_a, panel_b,
  panel_c, panel_d,
  ncol = 2,
  labels = c("A", "B", "C", "D"),
  label_size = 10
)

print("Multi-panel figure:")
print(fig5)

# Export as double-column Nature figure
export_publication(fig5, "figure5_multipanel.pdf",
                   width = 7.2, height = 5)

# ============================================================================
# Example 6: Using journal dimension presets
# ============================================================================

cat("\n=== Example 6: Journal Dimension Presets ===\n\n")

# Get Nature single column dimensions
nature_single <- journal_dims("nature", "single")
cat("Nature single column dimensions:\n")
print(nature_single)

# Get Science double column dimensions
science_double <- journal_dims("science", "double")
cat("\nScience double column dimensions:\n")
print(science_double)

# Create a simple plot
p6 <- ggplot(data, aes(x = group, y = value, fill = group)) +
  geom_violin(alpha = 0.8) +
  geom_boxplot(width = 0.1, fill = "white", alpha = 0.9) +
  scale_fill_nature() +
  labs(x = NULL, y = "Value", fill = "Group") +
  theme_cellpress(base_size = 8) +
  theme(legend.position = "bottom")

# Export using preset dimensions
export_publication(
  p6,
  "figure6_cellpress.pdf",
  width = nature_single$width,
  height = 3.5,
  dpi = nature_single$dpi
)

# ============================================================================
# Example 7: Different aesthetic variations
# ============================================================================

cat("\n=== Example 7: Theme Variations ===\n\n")

# Sample data for comparisons
comparison_data <- data.frame(
  Category = rep(LETTERS[1:5], each = 20),
  Value = c(rnorm(20, 10, 2), rnorm(20, 15, 2),
            rnorm(20, 12, 2), rnorm(20, 8, 2),
            rnorm(20, 14, 2))
)

# Nature theme
p7a <- ggplot(comparison_data, aes(x = Category, y = Value, fill = Category)) +
  geom_violin(alpha = 0.8) +
  scale_fill_nature() +
  labs(x = NULL, y = "Value", fill = "Category") +
  theme_nature(base_size = 8) +
  theme(legend.position = "none")

# Science theme
p7b <- ggplot(comparison_data, aes(x = Category, y = Value, fill = Category)) +
  geom_violin(alpha = 0.8) +
  scale_fill_nature() +
  labs(x = NULL, y = "Value", fill = "Category") +
  theme_science(base_size = 7) +
  theme(legend.position = "none")

# Cell Press theme
p7c <- ggplot(comparison_data, aes(x = Category, y = Value, fill = Category)) +
  geom_violin(alpha = 0.8) +
  scale_fill_nature() +
  labs(x = NULL, y = "Value", fill = "Category") +
  theme_cellpress(base_size = 8) +
  theme(legend.position = "none")

# PNAS theme
p7d <- ggplot(comparison_data, aes(x = Category, y = Value, fill = Category)) +
  geom_violin(alpha = 0.8) +
  scale_fill_nature() +
  labs(x = NULL, y = "Value", fill = "Category") +
  theme_pnas(base_size = 8) +
  theme(legend.position = "none")

# Display all themes
fig7 <- figure_publication(
  p7a, p7b, p7c, p7d,
  ncol = 2,
  labels = c("Nature", "Science", "Cell Press", "PNAS"),
  label_size = 9
)

print("Theme comparison:")
print(fig7)

export_publication(fig7, "figure7_theme_comparison.pdf",
                   width = 7, height = 5)

cat("\n=== All examples completed! ===\n")
cat("Check the working directory for exported PDF files.\n")
