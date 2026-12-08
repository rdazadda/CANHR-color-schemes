# canhrcolors 1.1.0

## R package

* New CANHR CEAL palette: deep teal, tundra green, warm berry, charcoal, muted gold
  and warm ivory. Get it with `canhrcolors(palette = "ceal")`, and use it in
  plots with `scale_color_canhr(palette = "ceal")` or
  `scale_fill_canhr(palette = "ceal")`.
* `canhrcolors()` takes several color names at once, ignores case and gives
  an error for unknown names.
* `scale_color_canhr()` and `scale_fill_canhr()` warn when a plot needs more
  colors than the palette has.
* New `scale_colour_canhr()` alias.

## Stata

* New `ceal` scheme with the CANHR CEAL colors.

# canhrcolors 1.0

* First release.
