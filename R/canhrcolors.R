canhr_palette <- c(
  "blue"       = "#236192",
  "gold"       = "#FFCD00",
  "green"      = "#71984A",
  "orange"     = "#DF6A2E",
  "cyan"       = "#87D1E6",
  "magenta"    = "#F45197",
  "dark blue"  = "#111C4E",
  "brown"      = "#774D28",
  "dark grey"  = "#66665D",
  "custard"    = "#F6DFA4",
  "light blue" = "#C4CFDA",
  "light grey" = "#C8C8C8"
)

ceal_palette <- c(
  "deep teal"    = "#165B63",
  "tundra green" = "#526B46",
  "warm berry"   = "#A43D52",
  "charcoal"     = "#263238",
  "muted gold"   = "#D6AA51",
  "warm ivory"   = "#F7F4EC"
)

palettes <- list(canhr = canhr_palette, ceal = ceal_palette)
palette_labels <- c(canhr = "CANHR", ceal = "CANHR CEAL")

#' CANHR colors
#'
#' Get hex codes for the brand colors of the Center for Alaska Native Health
#' Research (CANHR), from the CANHR palette or the CANHR CEAL palette.
#'
#' The CANHR palette has `"blue"`, `"gold"`, `"green"`, `"orange"`, `"cyan"`,
#' `"magenta"`, `"dark blue"`, `"brown"`, `"dark grey"`, `"custard"`,
#' `"light blue"` and `"light grey"`. The CANHR CEAL palette has
#' `"deep teal"`, `"tundra green"`, `"warm berry"`, `"charcoal"`,
#' `"muted gold"` and `"warm ivory"`. Each palette is returned in the order
#' used by [scale_color_canhr()] and [scale_fill_canhr()].
#'
#' @param x A character vector of color names from either palette, or `"all"`
#'   (the default) for every color in `palette`. Case is ignored, and `"gray"`
#'   can be used for `"grey"`.
#' @param palette The palette that `"all"` returns: `"canhr"` (the default)
#'   for the CANHR palette or `"ceal"` for the CANHR CEAL palette.
#'
#' @return An unnamed character vector of hex color codes.
#' @seealso [scale_color_canhr()], [theme_canhr()]
#' @export
#' @examples
#' canhrcolors()
#' canhrcolors(palette = "ceal")
#' canhrcolors("blue")
#' canhrcolors(c("blue", "deep teal"))
#'
#' barplot(1:6, col = canhrcolors()[1:6], border = NA)
#' hist(faithful$waiting, col = canhrcolors("blue"), border = "white")
canhrcolors <- function(x = "all", palette = "canhr") {
  if (!is.character(x) || anyNA(x)) {
    stop("`x` must be a character vector of color names.", call. = FALSE)
  }
  colors <- palette_colors(palette)

  key <- gsub("gray", "grey", tolower(x), fixed = TRUE)
  if (identical(key, "all")) {
    return(unname(colors))
  }

  all_colors <- unlist(unname(palettes))
  unknown <- x[!key %in% names(all_colors)]
  if (length(unknown) > 0) {
    stop(
      "Unknown CANHR color: ", quoted(unknown), ".\n",
      "Available colors: ", quoted(names(all_colors)), ".",
      call. = FALSE
    )
  }

  unname(all_colors[key])
}

palette_colors <- function(palette) {
  if (!is.character(palette) || length(palette) != 1 ||
      !tolower(palette) %in% names(palettes)) {
    stop("`palette` must be one of ", quoted(names(palettes)), ".",
         call. = FALSE)
  }
  palettes[[tolower(palette)]]
}

quoted <- function(x) {
  paste(encodeString(x, quote = "\""), collapse = ", ")
}
