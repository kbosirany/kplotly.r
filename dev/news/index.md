# Changelog

## kplotly.r (development version)

## kplotly.r 0.1.0

- First version: the plotly.js counterpart of kggplot, with the same
  arguments, so a call switches from a static to an interactive plot by
  changing the function name.
- plotly.js 4.1.2 is embedded (the “cartesian” bundle, 1.5 MB): the
  package only depends on htmlwidgets, not on the plotly R package and
  its dependencies (ggplot2, dplyr, tidyr, data.table…).
- [`kplotly()`](https://kbosirany.github.io/kplotly.r/dev/reference/kplotly.md)
  draws a complete interactive plot in one call: several `y` columns (or
  `"all"`) stacked and coloured by series, colours shared across layers,
  legend entries shown once and toggling a level in every layer, titles,
  themes, palettes, legend position. The `vars` argument of kplot is
  accepted.
- Time series (`Date`/`POSIXct` `x`, `ts` input) get a range slider
  (`slider = TRUE`) and a unified hover by default.
- Layer types: `point`, `line`, `step`, `area`, `bar` (alias `col`),
  guessed from the data when omitted. Themes: `default`, `minimal`,
  `bw`. Palettes: `plotly`, `okabe_ito`. All in extensible registries.
- Composition: `+` between two `kplotly` objects, `kplotly(p, data)`,
  [`kply_add()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  and functions of the widget added with `+`. Modifiers:
  [`kply_labs()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_theme()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_palette()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_legend()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_slider()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_layout()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_config()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_modify.md),
  [`kply_save()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_save.md).

### Changes since the first development version

- [`kply_register_theme()`](https://kbosirany.github.io/kplotly.r/dev/reference/kply_register_theme.md)
  accepts a function as `layout`, called each time a plot is built, like
  `kgg_register_theme()` in kggplot
  ([\#10](https://github.com/kbosirany/kplotly.r/issues/10)). A theme
  can then read options set after it was registered, such as a font
  family.

- Breaking: the theme and the palette `inrae` are removed, so kplotly.r
  refers to no institution, like kggplot
  ([\#6](https://github.com/kbosirany/kplotly.r/issues/6)). They move to
  the package `kplotly.r.inrae`
  (forge.inrae.fr/kevin.orlando/kplotly.r.inrae), which registers them
  when loaded. Replace `theme = "inrae"` with a neutral theme
  (`"minimal"`, `"bw"`) or load that package.

- A horizontal legend (`legend = "bottom"` or `"top"`) no longer covers
  the plot and the range slider when it has many entries: plotly.js
  reserves no margin for a legend anchored to the figure, so the widget
  now measures it and widens the margin on its side. A legend taller
  than a quarter of the figure scrolls (`maxheight`).
