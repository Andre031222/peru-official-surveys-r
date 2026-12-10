test_that("all ten sources are there", {
  s <- fa_surveys()
  expect_equal(nrow(s), 10)
  expect_setequal(s$survey, c("enaho", "endes", "ena", "epen", "enapres", "enut",
                              "enares", "eea", "escale", "cpv2017"))
})

test_that("years make sense", {
  expect_true(all(c(2004, 2024, 2025) %in% fa_years("enaho")))
  expect_false(2020 %in% fa_years("ena"))
  expect_equal(fa_years("cpv2017"), 2017L)
})

test_that("fa_catalog filters by year and keeps checksums", {
  c24 <- fa_catalog("enaho", 2024)
  expect_true(all(c24$year == 2024))
  expect_true("34" %in% c24$module)
  expect_true(all(nchar(na.omit(c24$sha256)) == 64))
})

test_that("EPEN files are told apart by period", {
  x <- fa_catalog("epen", 2024)
  dep <- x[x$series == "departamentos" & grepl("^Anual", x$period), ]
  expect_equal(nrow(dep), 1)
})

test_that("module codes are unique within each source and year", {
  # The catalogs shipped with the package, read as they are (no online lookup).
  for (f in list.files(system.file("catalog", package = "faperu"), "\\.yaml$", full.names = TRUE)) {
    m <- yaml::read_yaml(f)$modulos
    key <- vapply(m, function(e) paste(e$anio, e$codigo, e$serie %||% "", e$periodo %||% ""), "")
    expect_false(anyDuplicated(key) > 0, label = paste(basename(f), "repeats a module code:", key[duplicated(key)][1]))
  }
})

test_that("ESCALE files that share a number get one code each", {
  expect_equal(.escale_codes(c("01 Matricula_01", "01 Matricula_02", "02 Docentes_01", "03_Local")),
               c("01_01", "01_02", "02", "03"))
  expect_equal(.escale_codes(c("00_Padron", "00_Padlocal")), c("00_Padron", "00_Padlocal"))
})
