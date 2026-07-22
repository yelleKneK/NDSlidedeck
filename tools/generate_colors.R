# tools/generate_colors.R
#
# Regenerates the Notre Dame color definitions in beamerthemeNDSlidedeck.sty
# (and the two convenience colors in PsychometricDiagrams.sty) from the
# NDPalette R package, so the theme cannot drift from the palette.
#
# NDPalette (https://CRAN.R-project.org/package=NDPalette) is the single
# source of truth for these values; this script reads its nd_colors table
# and rewrites the marked block in each .sty file.
#
# Usage, from the repository root:
#   Rscript tools/generate_colors.R           # rewrite the generated blocks
#   Rscript tools/generate_colors.R --check   # verify only; error if stale
#
# Requires R with the NDPalette package installed from CRAN:
#   install.packages("NDPalette")
# R is needed only to regenerate the colors; using the theme requires no R
# at all.

suppressMessages(library(NDPalette))

check_only <- "--check" %in% commandArgs(trailingOnly = TRUE)

begin_marker <-
  "% === BEGIN GENERATED COLORS (do not edit; see tools/generate_colors.R) ==="
end_marker <-
  "% === END GENERATED COLORS ==="

# LaTeX color name from an nd_colors display name:
# "ND Blue" -> NDBlue, "Light Warm White" -> NDLightWarmWhite.
latex_name <- function(name) {
  n <- sub("^ND ", "", name)
  n <- gsub("[^A-Za-z0-9 ]", "", n)
  paste0("ND", gsub(" ", "", n))
}

# One \definecolor (or \providecolor) line, comment-aligned.
color_line <- function(cmd, name, hex, comment) {
  base <- sprintf("\\%s{%s}{HTML}{%s}", cmd, latex_name(name),
                  toupper(sub("^#", "", hex)))
  sprintf("%-46s%% %s", base, comment)
}

tab <- nd_colors[nd_colors$brand == "university", , drop = FALSE]

groups <- list(
  list(role = "primary",
       header = "University primary colors"),
  list(role = "secondary",
       header = "University secondary colors"),
  list(role = "tint",
       header = "University near-white tints (backgrounds and fills, not data colors)"),
  list(role = "former",
       header = "Former Notre Dame brand colors (no longer in the current brand guide)")
)

theme_lines <- c(sprintf(
  "%% Generated from NDPalette %s by tools/generate_colors.R.",
  as.character(utils::packageVersion("NDPalette"))))
for (g in groups) {
  rows <- tab[tab$role == g$role, , drop = FALSE]
  theme_lines <- c(theme_lines, "", sprintf("%% --- %s ---", g$header))
  for (i in seq_len(nrow(rows))) {
    theme_lines <- c(theme_lines,
      color_line("definecolor", rows$name[i], rows$hex[i],
                 sprintf("%s (%s)", rows$name[i], rows$role[i])))
  }
}

# PsychometricDiagrams carries only the two primaries, provided (not
# defined over) so it defers to the theme when both are loaded.
prim <- tab[tab$role == "primary", , drop = FALSE]
psy_lines <- c(sprintf(
  "%% Generated from NDPalette %s by tools/generate_colors.R.",
  as.character(utils::packageVersion("NDPalette"))))
for (i in seq_len(nrow(prim))) {
  psy_lines <- c(psy_lines,
    color_line("providecolor", prim$name[i], prim$hex[i],
               sprintf("%s (%s)", prim$name[i], prim$role[i])))
}

replace_block <- function(path, new_lines) {
  stopifnot(file.exists(path))
  old <- readLines(path)
  b <- which(old == begin_marker)
  e <- which(old == end_marker)
  if (length(b) != 1L || length(e) != 1L || e <= b) {
    stop("Markers not found (or malformed) in ", path, call. = FALSE)
  }
  new <- c(old[seq_len(b)], new_lines, old[e:length(old)])
  if (identical(old, new)) {
    message(path, ": up to date")
    return(invisible(FALSE))
  }
  if (check_only) {
    stop(path, " is stale. Run: Rscript tools/generate_colors.R",
         call. = FALSE)
  }
  writeLines(new, path)
  message(path, ": regenerated")
  invisible(TRUE)
}

replace_block("beamerthemeNDSlidedeck.sty", theme_lines)
replace_block("PsychometricDiagrams.sty", psy_lines)
