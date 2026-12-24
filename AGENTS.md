# kplotly.r: project context

## Goal

Draw a complete interactive plotly.js graphic (reshaping, series, colours,
labels, theme, legend, range slider) with one short call, and compose
plots with `+`. It is the interactive counterpart of kggplot: the same
arguments, so changing `kggplot(` into `kplotly(` turns a static plot
into an interactive one. Plot types, themes and palettes live in
registries (`kply_register_type()`, `kply_register_theme()`,
`kply_register_palette()`).

Test of an addition: does it shorten the call that draws or composes an
interactive plot, with the arguments of kggplot? Otherwise, pass the
plotly.js attribute through `kply_layout()` or `kply_config()`.

Quality attributes, in order (inferred on 2026-12-18, **to validate**):
ease of use in one call, parity with kggplot, few dependencies, light
maintenance, stability for the code that calls kplotly.r.

## Related repositories

- `kbosirany/kggplot`: the reference for the arguments, type names and
  registries. A change of its interface calls for the same change here.
- `kbosirany/kpkg.r`: writes the CI (`Dockerfile`, `.devcontainer/`,
  `.github/workflows/`, template version in their header). Update them
  with its functions, not by hand.
- `kevin.orlando/kplotly.r.inrae` (forge INRAE): the INRAE theme and
  palette, registered with `kply_register_theme()` when it is loaded. It
  depends on kplotly.r, never the reverse: a change of the registries
  reaches it.

## Decisions in force

- 2026-10-27: plotly.js is embedded (the "cartesian" bundle, 1.5 MB), so
  the package imports only htmlwidgets. Rejected: the plotly R package
  (ggplot2, dplyr, tidyr, data.table... as dependencies). Price: updating
  plotly.js is done by hand, in three places: the folder
  `inst/htmlwidgets/lib/plotly-<version>/`, `kplotly_widget.yaml` and the
  `Copyright` field of `DESCRIPTION`.
- 2026-10-28 (#1): plotly.js reserves no margin for a legend anchored to
  the figure, so `kplotly_widget.js` measures the drawn legend and widens
  the margin on its side; a top or bottom legend scrolls beyond a quarter
  of the figure (`maxheight = 0.25`).

- 2026-12-18 (#6): kplotly.r refers to no institution, like kggplot
  (kbosirany/kggplot#28). The INRAE theme and palette are in
  `kplotly.r.inrae`. Done while few callers exist: removing
  `theme = "inrae"` breaks the code that calls it. Rejected: one INRAE
  package for both kggplot and kplotly.r (kggplot.inrae would then
  depend on kplotly.r).
- 2026-12-24 (#12): `main` holds the last release and is the default
  branch from 0.1.0, as in kggplot and kpkg.r. `kplotly.r.inrae` names the
  branch it follows: its `dev` follows `dev`, its `main` follows `main`. A
  remote without a branch (`kbosirany/kplotly.r`) gets the last release.
  Release order: kplotly.r first, then `kplotly.r.inrae`, which requires
  that version.

## Check a change

```bash
Rscript -e 'devtools::document(); devtools::test()'
Rscript -e 'devtools::check()'
```

Tests build the widget (`fig()` in `tests/testthat/helper.R`): some errors
only appear at render time. What `kplotly_widget.js` does after drawing
(the legend margin) is outside their reach: check it in a browser, with
few and many legend entries.
