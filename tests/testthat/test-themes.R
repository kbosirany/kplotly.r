test_that("themes and palettes are registered", {
  expect_true(all(c("default", "minimal", "bw") %in% kply_themes()))
  expect_true(all(c("plotly", "okabe_ito") %in% kply_palettes()))
  # an institution's theme comes from its own package (#6)
  expect_false("inrae" %in% c(kply_themes(), kply_palettes()))
})

test_that("a built-in theme brings its palette and layout", {
  f <- fig(kplotly(weather, "date", c("rain", "temp"), theme = "minimal"))
  expect_equal(f$data[[1]]$line$color, "#1f77b4")
  expect_equal(f$layout$plot_bgcolor, "white")
})

test_that("palettes: names, vectors, named vectors and functions", {
  col <- function(p) vapply(fig(p)$data, function(tr) tr$line$color, "")
  base <- kplotly(weather, "date", c("rain", "temp"))
  expect_equal(col(kply_palette(base, "okabe_ito")), c("#E69F00", "#56B4E9"))
  expect_equal(col(kply_palette(base, c("black", "grey"))), c("black", "grey"))
  expect_equal(col(kply_palette(base, function(n) rep("blue", n))),
               c("blue", "blue"))
  expect_equal(col(kply_palette(base, c(temp = "red", "x" = "green")))[2],
               "red")
  many <- kplotly(data.frame(x = 1:12, y = 1:12, k = letters[1:12]), "x", "y",
                  color = "k", palette = c("white", "black"))
  expect_length(unique(vapply(fig(many)$data, function(t) t$marker$color, "")),
                12)
  expect_error(fig(kply_palette(base, 1)), "palette")
})

test_that("a list theme and the options are accepted", {
  f <- fig(kplotly(weather, "date", "temp", theme = list(plot_bgcolor = "red")))
  expect_equal(f$layout$plot_bgcolor, "red")
  withr::local_options(kplotly.theme = "bw", kplotly.palette = "okabe_ito")
  g <- fig(kplotly(weather, "date", "temp", theme = NULL))
  expect_true(g$layout$xaxis$mirror)
  expect_error(fig(kplotly(weather, "date", "temp", theme = "nope")),
               "Unknown theme")
  expect_error(fig(kplotly(weather, "date", "temp", theme = 1)), "theme")
})

test_that("custom themes can be registered", {
  kply_register_palette("traffic", c("#2ecc71", "#f1c40f"))
  kply_register_theme("traffic", list(plot_bgcolor = "#fafafa"),
                      palette = "traffic")
  on.exit({
    .kply$themes$traffic <- NULL
    .kply$palettes$traffic <- NULL
  })
  f <- fig(kplotly(weather, "date", "temp", theme = "traffic"))
  expect_equal(f$data[[1]]$line$color, "#2ecc71")
  expect_error(kply_register_theme("x", "bad"), "layout")
})

test_that("a function layout is called when the plot is built (#10)", {
  kply_register_theme("lazy", function() {
    list(font = list(family = getOption("kplotly.test.family", "Arial")))
  })
  kply_register_theme("broken", function() "bad")
  on.exit({
    .kply$themes$lazy <- NULL
    .kply$themes$broken <- NULL
  })

  # an option set after registration still reaches the plot
  withr::local_options(kplotly.test.family = "Raleway")
  f <- fig(kplotly(weather, "date", "temp", theme = "lazy"))
  expect_equal(f$layout$font$family, "Raleway")

  expect_error(fig(kplotly(weather, "date", "temp", theme = "broken")),
               "must return a list")
})
