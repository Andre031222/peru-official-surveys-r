test_that("an empty population is refused", {
  expect_error(faperu:::.design(data.frame(), "enaho"), class = "faperu_error_empty")
})

test_that("department domains work on a real indicator", {
  skip_if_no_local()
  r <- fa_indicator("pobreza_monetaria", 2024, by = "department", cache = local_root())
  expect_equal(nrow(r), 25)
  expect_true(all(r$estimate > 0 & r$estimate < 1))
  expect_true(all(r$quality %in% c("muy buena", "buena", "aceptable", "referencial")))
})

test_that("modules are found by name when INEI renumbers them", {
  expect_equal(faperu:::.module_named("endes", 2019, "Peso y talla"), "74")
  expect_equal(faperu:::.module_named("endes", 2020, "Peso y talla"), "1638")
  expect_equal(faperu:::.module_named("ena", 2024, "PRODUCTOR/A AGROPECUARIO/A Y SU FAMILIA"), "1911")
  expect_error(faperu:::.module_named("ena", 2024, "no such chapter"), class = "faperu_error_not_available")
})
