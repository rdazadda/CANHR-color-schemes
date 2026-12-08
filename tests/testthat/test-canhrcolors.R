test_that("each palette is returned in order", {
  canhr <- canhrcolors()
  ceal <- canhrcolors(palette = "ceal")

  expect_null(names(canhr))
  expect_equal(canhr[1:3], c("#236192", "#FFCD00", "#71984A"))
  expect_equal(ceal[1:3], c("#165B63", "#526B46", "#A43D52"))
  expect_match(c(canhr, ceal), "^#[0-9A-F]{6}$")
  expect_length(intersect(canhr, ceal), 0)
})

test_that("colors can be selected by name from either palette", {
  expect_equal(canhrcolors("blue"), "#236192")
  expect_equal(canhrcolors(c("gold", "deep teal")), c("#FFCD00", "#165B63"))
  expect_equal(canhrcolors("blue", palette = "ceal"), "#236192")
})

test_that("names ignore case and accept gray for grey", {
  expect_equal(canhrcolors("Dark Gray"), canhrcolors("dark grey"))
  expect_equal(canhrcolors("ALL"), canhrcolors())
  expect_equal(canhrcolors(palette = "CEAL"), canhrcolors(palette = "ceal"))
})

test_that("invalid input is an error", {
  expect_error(canhrcolors("purple"), "Unknown CANHR color")
  expect_error(canhrcolors(1), "character vector")
  expect_error(canhrcolors(NA_character_), "character vector")
  expect_error(canhrcolors(palette = "uaf"), "`palette` must be one of")
})
