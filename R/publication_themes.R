#' Publication-Quality ggplot2 Themes
#'
#' A collection of themes and color scales for creating publication-ready
#' figures that match the style of top-tier journals.
#'
#' @name publication_themes
#' @docType package
#'

NULL

#' Nature Journal Theme
#'
#' A clean, minimalist theme matching the style of Nature family journals.
#' Optimized for single-column (89mm) and double-column (183mm) figures.
#'
#' @param base_size Base font size in points (default: 8 for Nature)
#' @param base_family Font family (default: "Arial")
#' @param strip_background Include background in facet strips (default: FALSE)
#'
#' @return A ggplot2 theme object
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg)) + geom_point()
#' p + theme_nature()
#'
#' @export
theme_nature <- function(base_size = 8, base_family = "Arial",
                         strip_background = FALSE) {

  theme_bw(base_size = base_size, base_family = base_family) +
    theme(
      # Remove panel backgrounds and borders
      panel.background = element_rect(fill = "white", color = NA),
      panel.grid.major = element_line(color = "grey85", linewidth = 0.25),
      panel.grid.minor = element_blank(),

      # Clean axis lines
      axis.line = element_line(color = "black", linewidth = 0.25),
      axis.ticks = element_line(color = "black", linewidth = 0.25),

      # Text styling
      plot.title = element_text(face = "bold", size = base_size * 1.2,
                                hjust = 0, margin = margin(b = 5)),
      axis.title = element_text(face = "bold", size = base_size),
      axis.text = element_text(size = base_size * 0.9, color = "black"),

      # Legend styling
      legend.position = "right",
      legend.background = element_rect(fill = "white", color = "grey50"),
      legend.key = element_rect(fill = "white", color = NA),
      legend.title = element_text(face = "bold", size = base_size),
      legend.text = element_text(size = base_size * 0.9),
      legend.margin = margin(5, 5, 5, 5),

      # Facet strips
      strip.background = if (strip_background) {
        element_rect(fill = "grey90", color = "grey50")
      } else {
        element_rect(fill = NA, color = NA)
      },
      strip.text = element_text(face = "bold", size = base_size),

      # Plot margins
      plot.margin = margin(5, 5, 5, 5),

      # Remove default plot background
      plot.background = element_rect(fill = "white", color = NA),

      # Complete theme
      complete = TRUE
    )
}


#' Science Journal Theme
#'
#' A compact theme optimized for Science journal submissions.
#' Designed for smaller column widths (57mm single, 114mm double).
#'
#' @param base_size Base font size in points (default: 7 for Science)
#' @param base_family Font family (default: "Arial")
#'
#' @return A ggplot2 theme object
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg)) + geom_point()
#' p + theme_science()
#'
#' @export
theme_science <- function(base_size = 7, base_family = "Arial") {

  theme_minimal(base_size = base_size, base_family = base_family) +
    theme(
      # Minimal grid
      panel.grid.major = element_line(color = "grey90", linewidth = 0.2),
      panel.grid.minor = element_blank(),

      # Axis styling
      axis.line = element_line(color = "black", linewidth = 0.3),
      axis.ticks = element_line(color = "black", linewidth = 0.3),
      axis.title = element_text(face = "bold", size = base_size * 1.1),
      axis.text = element_text(size = base_size, color = "black"),

      # Plot title
      plot.title = element_text(face = "bold", size = base_size * 1.3,
                                hjust = 0),

      # Legend
      legend.position = "bottom",
      legend.title = element_text(face = "bold", size = base_size),
      legend.text = element_text(size = base_size * 0.9),
      legend.box = "horizontal",

      # Strips
      strip.background = element_blank(),
      strip.text = element_text(face = "bold"),

      # Margins
      plot.margin = margin(3, 3, 3, 3),

      complete = TRUE
    )
}


#' Cell Press Journal Theme
#'
#' A professional theme for Cell Press journals (Cell, Molecular Cell, etc.).
#' Optimized for single-column (85mm) and double-column (178mm) figures.
#'
#' @param base_size Base font size in points (default: 8)
#' @param base_family Font family (default: "Arial")
#'
#' @return A ggplot2 theme object
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg)) + geom_point()
#' p + theme_cellpress()
#'
#' @export
theme_cellpress <- function(base_size = 8, base_family = "Arial") {

  theme_classic(base_size = base_size, base_family = base_family) +
    theme(
      # Clean panel
      panel.background = element_rect(fill = "white", color = NA),
      panel.grid = element_blank(),

      # Axis lines
      axis.line = element_line(color = "black", linewidth = 0.35),
      axis.ticks = element_line(color = "black", linewidth = 0.35),
      axis.title = element_text(face = "bold", size = base_size * 1.1),
      axis.text = element_text(size = base_size * 0.95, color = "black"),

      # Plot elements
      plot.title = element_text(face = "bold", size = base_size * 1.2,
                                hjust = 0, margin = margin(b = 6)),

      # Legend
      legend.position = "right",
      legend.background = element_rect(fill = "white", color = "grey70"),
      legend.key = element_rect(fill = "white", color = NA),
      legend.title = element_text(face = "bold", size = base_size),
      legend.text = element_text(size = base_size * 0.9),
      legend.box.spacing = unit(4, "pt"),

      # Strips
      strip.background = element_rect(fill = "grey95", color = "grey70"),
      strip.text = element_text(face = "bold", size = base_size),

      # Margins
      plot.margin = margin(4, 4, 4, 4),

      complete = TRUE
    )
}


#' PNAS Journal Theme
#'
#' Theme matching Proceedings of the National Academy of Sciences style.
#'
#' @param base_size Base font size in points (default: 8)
#' @param base_family Font family (default: "Arial")
#'
#' @return A ggplot2 theme object
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg)) + geom_point()
#' p + theme_pnas()
#'
#' @export
theme_pnas <- function(base_size = 8, base_family = "Arial") {

  theme_bw(base_size = base_size, base_family = base_family) +
    theme(
      # Minimal grid
      panel.grid.major = element_line(color = "gray80", linewidth = 0.2),
      panel.grid.minor = element_blank(),
      panel.background = element_rect(fill = "white", color = NA),

      # Axis styling
      axis.line = element_line(color = "black", linewidth = 0.3),
      axis.ticks = element_line(color = "black", linewidth = 0.3),
      axis.title = element_text(face = "bold", size = base_size),
      axis.text = element_text(size = base_size * 0.9, color = "black"),

      # Legend
      legend.position = "right",
      legend.key = element_rect(fill = "white", color = NA),
      legend.title = element_text(face = "bold", size = base_size),
      legend.text = element_text(size = base_size * 0.9),

      # Strips
      strip.background = element_rect(fill = "gray90", color = "gray50"),
      strip.text = element_text(face = "bold"),

      complete = TRUE
    )
}


#' Colorblind-Safe Theme
#'
#' A theme optimized for colorblind accessibility using high-contrast
#' color schemes and clear visual hierarchy.
#'
#' @param base_size Base font size in points (default: 10)
#' @param base_family Font family (default: "sans")
#' @param palette Color palette to use ("viridis", "okabe-ito", or "default")
#'
#' @return A ggplot2 theme object
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
#'   geom_point(size = 3)
#' p + theme_colorblind()
#'
#' @export
theme_colorblind <- function(base_size = 10, base_family = "sans",
                             palette = "viridis") {

  theme_minimal(base_size = base_size, base_family = base_family) +
    theme(
      # Grid
      panel.grid.major = element_line(color = "grey90", linewidth = 0.3),
      panel.grid.minor = element_blank(),

      # Axis
      axis.line = element_line(color = "black", linewidth = 0.4),
      axis.ticks = element_line(color = "black", linewidth = 0.4),
      axis.title = element_text(face = "bold", size = base_size * 1.1),
      axis.text = element_text(size = base_size, color = "black"),

      # Legend
      legend.position = "right",
      legend.title = element_text(face = "bold", size = base_size),
      legend.text = element_text(size = base_size),
      legend.key.size = unit(0.8, "lines"),

      complete = TRUE
    )
}


#' Nature Journal Color Scale
#'
#' Color palette inspired by Nature journal figures.
#'
#' @param palette Palette name ("default", "vibrant", "muted")
#' @param discrete Use discrete colors (TRUE) or continuous (FALSE)
#' @param reverse Reverse the color order
#'
#' @return A color scale object for ggplot2
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
#'   geom_point(size = 3)
#' p + scale_color_nature()
#'
#' @export
scale_color_nature <- function(palette = "default", discrete = TRUE,
                               reverse = FALSE) {
  colors <- nature_colors(palette)

  if (reverse) colors <- rev(colors)

  if (discrete) {
    discrete_scale("color", "nature_nature",
                   palette = function(x) colors[1:x],
                   guide = "legend")
  } else {
    # For continuous, use gradient approximation
    scale_color_gradientn(colors = colors,
                          guide = "colorbar")
  }
}

#' @rdname scale_color_nature
#' @export
scale_fill_nature <- function(palette = "default", discrete = TRUE,
                              reverse = FALSE) {
  colors <- nature_colors(palette)

  if (reverse) colors <- rev(colors)

  if (discrete) {
    discrete_scale("fill", "nature_nature",
                   palette = function(x) colors[1:x],
                   guide = "legend")
  } else {
    scale_fill_gradientn(colors = colors,
                         guide = "colorbar")
  }
}


#' Nature Color Palettes
#'
#' @param palette Palette name
#' @return Character vector of hex colors
#' @keywords internal
nature_colors <- function(palette = "default") {
  palettes <- list(
    default = c("#3B4992", "#EE0000", "#008B45", "#631879",
                "#E69F00", "#009E73", "#56B4E9", "#D55E00"),
    vibrant = c("#0072B2", "#D55E00", "#009E73", "#CC79A7",
                "#F0E442", "#56B4E9", "#E69F00", "#000000"),
    muted = c("#7CAE00", "#00BFC4", "#F8766D", "#B79F00",
              "#FA8A00", "#9400D3", "#C77CFF", "#7F7F7F")
  )

  if (!palette %in% names(palettes)) {
    warning("Palette '", palette, "' not found. Using 'default'.")
    palette <- "default"
  }

  palettes[[palette]]
}


#' Okabe-Ito Colorblind-Safe Palette
#'
#' The 9-color palette from Okabe & Ito (2008) that is
#' accessible to people with color vision deficiencies.
#'
#' @return A color scale for ggplot2
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +
#'   geom_point(size = 3)
#' p + scale_color_okabe_ito()
#'
#' @export
scale_color_okabe_ito <- function() {
  okabe_ito <- c(
    "#E69F00", "#56B4E9", "#009E73", "#F0E442",
    "#0072B2", "#D55E00", "#CC79A7", "#999999", "#000000"
  )

  discrete_scale("color", "okabe_ito",
                 palette = function(x) okabe_ito[1:x],
                 guide = "legend")
}

#' @rdname scale_color_okabe_ito
#' @export
scale_fill_okabe_ito <- function() {
  okabe_ito <- c(
    "#E69F00", "#56B4E9", "#009E73", "#F0E442",
    "#0072B2", "#D55E00", "#CC79A7", "#999999", "#000000"
  )

  discrete_scale("fill", "okabe_ito",
                 palette = function(x) okabe_ito[1:x],
                 guide = "legend")
}


#' Export Figure for Journal Submission
#'
#' Save a ggplot with proper dimensions and DPI for journal submission.
#' Handles common file formats and ensures proper output settings.
#'
#' @param plot A ggplot object
#' @param filename Output filename (extension determines format)
#' @param width Width in inches (default: 3.5 for Nature single column)
#' @param height Height in inches
#' @param dpi Resolution in dots per inch (default: 300)
#' @param units Units for width/height (default: "in")
#' @param device Device to use (auto-detected from filename)
#' @param color_space Color space: "RGB", "CMYK", or "gray"
#'
#' @return Invisibly returns the plot
#'
#' @examples
#' library(ggplot2)
#' p <- ggplot(mtcars, aes(x = wt, y = mpg)) + geom_point()
#'
#' # Nature single column figure
#' export_publication(p, "figure.pdf", width = 3.5, height = 3)
#'
#' # Nature double column figure
#' export_publication(p, "figure.pdf", width = 7.2, height = 5)
#'
#' @export
export_publication <- function(plot, filename, width = 3.5, height = 3,
                               dpi = 300, units = "in",
                               device = NULL, color_space = "RGB") {

  # Auto-detect device from filename
  if (is.null(device)) {
    ext <- tolower(tools::file_ext(filename))

    device <- switch(ext,
                     "pdf" = "pdf",
                     "png" = "png",
                     "tiff" = "tiff",
                     "tif" = "tiff",
                     "eps" = "eps",
                     "svg" = "svg",
                     "jpg" = "jpeg",
                     "jpeg" = "jpeg",
                     "pdf")  # default to PDF
  }

  # Set up extrafont for better font rendering
  if (requireNamespace("extrafont", quietly = TRUE)) {
    # Font loading is typically done at session level
    # extrafont::loadfonts()
  }

  # Save with appropriate settings
  ggsave(
    filename = filename,
    plot = plot,
    width = width,
    height = height,
    dpi = dpi,
    units = units,
    device = device,
    bg = "white"
  )

  message(sprintf("Figure saved: %s (%.1f x %.1f %s, %d DPI)",
                  filename, width, height, units, dpi))

  invisible(plot)
}


#' Journal Figure Dimensions
#'
#' Returns standard dimensions for various journals in inches.
#'
#' @param journal Journal name
#' @param layout "single" or "double" column layout
#'
#' @return Named list with width, height_max, and dpi recommendations
#'
#' @examples
#' journal_dims("nature", "single")
#' journal_dims("science", "double")
#'
#' @export
journal_dims <- function(journal = "nature", layout = "single") {

  # Standard dimensions (converted from mm to inches)
  journals <- list(
    nature = list(
      single = list(width = 3.5, height_max = 9.2, dpi = 300),
      double = list(width = 7.2, height_max = 9.2, dpi = 300)
    ),
    science = list(
      single = list(width = 2.25, height_max = 9, dpi = 300),
      double = list(width = 4.5, height_max = 9, dpi = 300)
    ),
    cell = list(
      single = list(width = 3.3, height_max = 9, dpi = 300),
      double = list(width = 7, height_max = 9, dpi = 300)
    ),
    pnas = list(
      single = list(width = 3.4, height_max = 8.9, dpi = 300),
      double = list(width = 7, height_max = 8.9, dpi = 300)
    ),
    plos_one = list(
      single = list(width = 6.7, height_max = 9.1, dpi = 300),
      double = NULL
    ),
    elife = list(
      single = list(width = 7.2, height_max = 9.6, dpi = 300),
      double = NULL
    )
  )

  journal <- tolower(journal)
  layout <- tolower(layout)

  if (!journal %in% names(journals)) {
    warning("Journal '", journal, "' not found. Using Nature dimensions.")
    journal <- "nature"
  }

  if (!layout %in% names(journals[[journal]])) {
    warning("Layout '", layout, "' not available. Using single column.")
    layout <- "single"
  }

  journals[[journal]][[layout]]
}


#' Create Publication-Ready Multi-Panel Figure
#'
#' Combine multiple ggplots into a single publication-ready figure
#' with proper panel labels and consistent theming.
#'
#' @param ... Individual ggplot objects
#' @param labels Character vector of panel labels (e.g., c("A", "B", "C"))
#' @param ncol Number of columns
#' @param nrow Number of rows
#' @param tag_suffix Suffix to add after labels (default: ")")
#' @param theme Theme to apply to all plots (NULL to keep original)
#' @param label_size Font size for panel labels
#' @param label_fontface Font face for panel labels (default: "bold")
#'
#' @return A combined patchwork/ggplot object
#'
#' @examples
#' library(ggplot2)
#' p1 <- ggplot(mtcars, aes(wt, mpg)) + geom_point()
#' p2 <- ggplot(mtcars, aes(cyl, mpg)) + geom_boxplot()
#' p3 <- ggplot(mtcars, aes(gear, mpg)) + geom_violin()
#'
#' figure_publication(p1, p2, p3, ncol = 2)
#'
#' @export
figure_publication <- function(..., labels = NULL, ncol = NULL, nrow = NULL,
                              tag_suffix = ")", theme = NULL,
                              label_size = 12, label_fontface = "bold") {

  if (!requireNamespace("patchwork", quietly = TRUE)) {
    stop("Package 'patchwork' is required. Install with: install.packages('patchwork')")
  }

  plots <- list(...)

  # Apply consistent theme if specified
  if (!is.null(theme)) {
    plots <- lapply(plots, function(p) p + theme)
  }

  # Combine plots
  fig <- patchwork::wrap_plots(plots, ncol = ncol, nrow = nrow)

  # Add panel labels
  if (is.null(labels)) {
    labels <- LETTERS[1:length(plots)]
  }

  fig <- fig + patchwork::plot_annotation(
    tag_levels = list(labels),
    tag_suffix = tag_suffix,
    tag_size = label_size,
    tag_fontface = label_fontface
  )

  fig
}
