# Rebuilds VALIDATION.md and validation/validation.csv: every figure INEI
# published for a ready indicator, computed again with faperu and compared
# at the decimal INEI printed. Anyone can run it with the installed package:
#
#   install.packages("faperu", repos = c("https://faperu.ftorres.org/r", "https://cloud.r-project.org"))
#   Rscript data-raw/validation.R            # downloads what is missing to fa_cache()
#
# FAPERU_LOCAL=<folder> uses a local copy of the microdata instead.
suppressPackageStartupMessages(library(faperu))
options(survey.lonely.psu = "adjust")
if (nzchar(Sys.getenv("FAPERU_LOCAL"))) fa_cache(Sys.getenv("FAPERU_LOCAL"))

ind <- fa_indicators()
soles <- grepl("soles", ind$label)
rows <- list()
for (i in seq_len(nrow(ind))) {
  years <- as.integer(strsplit(ind$checked_years[i], ", ")[[1]])
  for (y in years) {
    for (by in c("national", "area")) {
      if (by == "area" && ind$survey[i] == "ena") next     # ENA has no urban/rural split
      e <- suppressWarnings(suppressMessages(fa_indicator(ind$id[i], y, by = by)))
      e <- e[!is.na(e$official), , drop = FALSE]
      if (!nrow(e)) next
      rows[[length(rows) + 1]] <- data.frame(
        indicator = ind$id[i], survey = toupper(ind$survey[i]), year = y,
        domain = if (by == "national") "national" else ifelse(e$domain %in% c("1", "urban"), "urban", "rural"),
        unit = if (soles[i]) "soles" else "percent",
        faperu = if (soles[i]) e$estimate else 100 * e$estimate,
        inei = if (soles[i]) e$official else 100 * e$official,
        source = e$source, stringsAsFactors = FALSE)
    }
  }
}

# The 2017 Census: people counted, by sex and by department, from the
# REDATAM database (fa_redatam(), needs the suggested redatamx package),
# against INEI, Peru: Perfil Sociodemografico 2017 (Lib1539), tables 1.5
# and 1.17. Counts must be equal, not just close.
census_src <- c(
  dep = "INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.5, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf",
  sex = "INEI, Peru: Perfil Sociodemografico, Censos Nacionales 2017, table 1.17, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib1539/cap01.pdf")
census_official <- c(
    national = 29381884, men = 14450757, women = 14931127,
    `01` = 379384,
    `02` = 1083519,
    `03` = 405759,
    `04` = 1382730,
    `05` = 616176,
    `06` = 1341012,
    `07` = 994494,
    `08` = 1205527,
    `09` = 347639,
    `10` = 721047,
    `11` = 850765,
    `12` = 1246038,
    `13` = 1778080,
    `14` = 1197260,
    `15` = 9485405,
    `16` = 883510,
    `17` = 141070,
    `18` = 174863,
    `19` = 254065,
    `20` = 1856809,
    `21` = 1172697,
    `22` = 813381,
    `23` = 329332,
    `24` = 224863,
    `25` = 496459)
if (requireNamespace("redatamx", quietly = TRUE)) {
  sx <- fa_redatam("freq PERSONA.C5P2")
  dp <- fa_redatam("freq DEPARTAM.CCDD by PERSONA.C5P2")
  dp <- tapply(dp$value, dp$CCDD1_value, sum)
  got <- c(national = sum(sx$value), men = sx$value[sx$C5P21_value == 1], women = sx$value[sx$C5P21_value == 2], dp)
  k <- names(census_official)
  rows[[length(rows) + 1]] <- data.frame(
    indicator = "poblacion_censada", survey = "CPV", year = 2017L, domain = k, unit = "people",
    faperu = unname(got[k]), inei = unname(census_official[k]),
    source = ifelse(k %in% c("men", "women"), census_src["sex"], census_src["dep"]), stringsAsFactors = FALSE)
} else {
  message("redatamx is not installed: the 2017 Census is left out of the report.")
}

# The 2025 School Census: public-sector enrolment by level and area, summed
# from the services register (module 00, TALUM per service; GESTION 1 and 2
# are public), against MINEDU, ESCALE, Magnitudes Peru, table "Matricula en
# la gestion publica por area segun niveles y modalidades, 2025". Counts
# must be equal.
ce_src <- "MINEDU, ESCALE, Magnitudes Peru: public enrolment by level and area, 2025, https://escale.minedu.gob.pe/documents/inicio/Publicaciones/Boletin%20regional/Magnitudes-PERU.pdf"
ce_levels <- list(
  total = c("A1", "A2", "A3", "A5", "B0", "F0", "D1", "D2", "E0", "E1", "E2", "L0", "K0", "P0", "T0", "S0", "M0"),
  basica_regular = c("A1", "A2", "A3", "A5", "B0", "F0"), inicial_escolarizada = c("A1", "A2", "A3"),
  inicial_no_escolarizada = "A5", primaria = "B0", secundaria = "F0", basica_alternativa = c("D1", "D2"),
  basica_especial = c("E0", "E1", "E2"), tecnico_productiva = "L0",
  superior_no_universitaria = c("K0", "P0", "T0", "S0", "M0"), pedagogica = c("K0", "P0"),
  tecnologica = c("T0", "S0"), artistica = "M0")
ce_official <- rbind(
  total = c(6731402, 4790443, 1940959), basica_regular = c(6225274, 4325518, 1899756),
  inicial_escolarizada = c(1121038, 777682, 343356), inicial_no_escolarizada = c(149760, 68537, 81223),
  primaria = c(2712124, 1869522, 842602), secundaria = c(2242352, 1609777, 632575),
  basica_alternativa = c(151356, 143840, 7516), basica_especial = c(28059, 27109, 950),
  tecnico_productiva = c(138767, 123680, 15087), superior_no_universitaria = c(187946, 170296, 17650),
  pedagogica = c(42149, 40190, 1959), tecnologica = c(138211, 122986, 15225), artistica = c(7586, 7120, 466))
colnames(ce_official) <- c("total", "urban", "rural")
pad <- as.data.frame(fa_read("escale", 2025, "00"))
pad <- pad[pad$gestion %in% c("1", "2") & pad$estado %in% "1", ]
pad$talum <- as.numeric(pad$talum)
for (lv in names(ce_levels)) {
  x <- pad[pad$niv_mod %in% ce_levels[[lv]], ]
  got <- c(total = sum(x$talum, na.rm = TRUE), urban = sum(x$talum[x$area_censo == "1"], na.rm = TRUE),
           rural = sum(x$talum[x$area_censo == "2"], na.rm = TRUE))
  rows[[length(rows) + 1]] <- data.frame(
    indicator = "matricula_publica", survey = "CE", year = 2025L,
    domain = paste0(lv, ":", names(got)), unit = "people",
    faperu = unname(got), inei = unname(ce_official[lv, names(got)]), source = ce_src, stringsAsFactors = FALSE)
}

# ENARES 2024: women aged 18 and over, currently or formerly in union, under
# economic dependence on their partner or former partner, following INEI's
# indicator sheet 8.3.16 (annex of the ENARES 2024 report), national and by
# department (Lima Metropolitana and Region Lima apart), against table 1.09.
enares_src <- "INEI, Encuesta Nacional sobre Relaciones Sociales ENARES 2024, informe de principales resultados, table 1.09, https://www.inei.gob.pe/media/MenuRecursivo/publicaciones_digitales/Est/Lib2031/libro.pdf"
enares_official <- c(`national` = 28.6, `01` = 30.1, `02` = 37.5, `03` = 17.8, `04` = 22.5, `05` = 24.1, `06` = 30.0, `07` = 30.1, `08` = 22.5, `09` = 27.1, `10` = 25.9, `11` = 28.3, `12` = 22.5, `13` = 40.7, `14` = 45.1, `15LM` = 29.4, `15RL` = 28.6, `16` = 20.6, `17` = 12.1, `18` = 19.6, `19` = 25.5, `20` = 32.4, `21` = 16.7, `22` = 23.4, `23` = 17.3, `24` = 24.8, `25` = 21.0)
ea <- as.data.frame(fa_read("enares", 2024, "1943"))
eb <- as.data.frame(fa_read("enares", 2024, "1945"))
eb <- eb[, c("id", grep("^c1p4(03|20)c_c[123]_[1-6]$", names(eb), value = TRUE))]
em <- merge(ea[, c("id", "conglome", "ccdd", "ccpp", "c1p302", "factor_muj")], eb, by = "id")
nm <- function(v) suppressWarnings(as.numeric(v))
q <- function(p, k, i) nm(em[[sprintf("c1%sc_c%d_%d", p, k, i)]])
any6 <- function(f) Reduce(`|`, lapply(1:6, f))
cur <- any6(function(i) (q("p403", 1, i) %in% c(2, 3, 6) & q("p403", 3, i) %in% 2) | (q("p403", 1, i) %in% c(4, 5) & q("p403", 2, i) %in% 5))
prev <- any6(function(i) (q("p420", 1, i) %in% c(4, 5) & q("p420", 2, i) %in% 23 & q("p420", 3, i) %in% 2) | (q("p420", 1, i) %in% c(2, 3, 6) & q("p420", 3, i) %in% 2))
p302 <- nm(em$c1p302)
em$fa_y <- as.numeric(ifelse(p302 %in% 1:2, cur, prev))
em <- em[p302 %in% 1:5 & !is.na(nm(em$factor_muj)), ]
em$dom <- sprintf("%02d", nm(em$ccdd))
lima <- em$dom == "15"
em$dom[lima] <- ifelse(nm(em$ccpp[lima]) == 1, "15LM", "15RL")
ed <- suppressMessages(fa_design(em, "enares", weight = "factor_muj"))
got <- c(national = unname(coef(survey::svymean(~fa_y, ed))))
for (k in setdiff(names(enares_official), "national")) got[k] <- coef(survey::svymean(~fa_y, subset(ed, dom == k)))
rows[[length(rows) + 1]] <- data.frame(
  indicator = "dependencia_economica", survey = "ENARES", year = 2024L, domain = names(enares_official), unit = "percent",
  faperu = 100 * unname(got[names(enares_official)]), inei = unname(enares_official), source = enares_src, stringsAsFactors = FALSE)
v <- do.call(rbind, rows)
v$digits <- ifelse(v$unit %in% c("soles", "people"), 0, 1)
v$match <- round(v$faperu, v$digits) == round(v$inei, v$digits)
v$gap <- abs(v$faperu - v$inei)
dir.create("validation", showWarnings = FALSE)
write.csv(v, "validation/validation.csv", row.names = FALSE)

# The report.
fmt <- function(x, d) formatC(x, format = "f", digits = d)
by_ind <- split(v, factor(v$indicator, levels = c(ind$id, "dependencia_economica", "poblacion_censada", "matricula_publica")))
md <- c(
  "# Validation against official INEI figures",
  "",
  sprintf("faperu %s reproduces **%d of %d** figures that INEI and MINEDU published, at the published decimal; census counts exactly.",
          as.character(packageVersion("faperu")), sum(v$match), nrow(v)),
  sprintf("Generated on %s with `data-raw/validation.R`; the table is also in `validation/validation.csv`.", format(Sys.Date())),
  "",
  "Each figure is computed from the microdata with its sampling design (`fa_indicator()`) and compared",
  "with the number in the INEI publication named in the last column. Percentages are compared at one",
  "decimal, money in whole soles. The same comparison runs in the package tests (`tests/testthat/test-indicator.R`).",
  "",
  "| Indicator | Survey | Years | Figures | Match | Largest gap |",
  "|---|---|---|---:|---:|---:|")
for (x in by_ind) {
  if (!nrow(x)) next
  yrs <- if (min(x$year) == max(x$year)) as.character(min(x$year)) else sprintf("%d-%d", min(x$year), max(x$year))
  md <- c(md, sprintf("| `%s` | %s | %s | %d | %d | %s %s |", x$indicator[1], x$survey[1], yrs,
                      nrow(x), sum(x$match), fmt(max(x$gap), if (x$unit[1] == "percent") 2 else if (x$unit[1] == "soles") 1 else 0),
                      switch(x$unit[1], soles = "soles", people = "people", "points")))
}
md <- c(md, "", "## Every figure", "")
for (x in by_ind) {
  if (!nrow(x)) next
  d <- x$digits[1]
  md <- c(md, sprintf("### `%s`", x$indicator[1]), "",
          "| Year | Domain | faperu | INEI | Match | Source |", "|---:|---|---:|---:|:---:|---|")
  x <- x[order(-x$year, match(x$domain, c("national", "urban", "rural", "men", "women")), x$domain), ]
  src <- sub(",?\\s*(https?://\\S+)$", "", x$source)
  url <- regmatches(x$source, regexpr("https?://\\S+$", x$source))
  link <- ifelse(grepl("https?://", x$source), sprintf("[%s](%s)", src, sub(".*(https?://\\S+)$", "\\1", x$source)), src)
  fd <- if (x$unit[1] == "people") 0 else d + 1
  md <- c(md, sprintf("| %d | %s | %s | %s | %s | %s |", x$year, x$domain, fmt(x$faperu, fd), fmt(x$inei, d),
                      ifelse(x$match, "yes", "**no**"), link), "")
}
# What is not reproduced yet, said plainly.
md <- c(md, "## Not reproduced yet", "",
  "These sources have no figure in the table above. The reason for each:", "",
  "| Source | Published figure tried | Status |", "|---|---|---|",
  "| ENUT 2024 | Daily time in unpaid work by sex (INEI, ENUT 2024 main results, chart III.1.1) | The public microdata have no time-use diary: chapter 600 holds only an observations field. Not reproducible with the files INEI publishes. |",
  "| ENAPRES 2024 | Urban population aged 15 and over victim of a crime in the last 12 months, 27.1% (INEI, Victimizacion en el Peru 2025) | Closest so far 26.5% (P615 items without vandalism, weight FACTOR_CAP600B, 15 and over); 29.6% with vandalism. INEI's exact list of crimes is not given in the report. |",
  "| ENARES 2024 | Standard errors and confidence intervals of `dependencia_economica` | Estimates and sample sizes are equal; standard errors and 95% intervals (logit) differ by 0.1 to 0.2 points, most likely because INEI publishes no strata variable for ENARES, so the design has none. |",
  "| EEA 2024 | Figures by economic sector | No published table of results was found; the EEA 2024 also measures the economic year 2023. |",
  "")
writeLines(md, "VALIDATION.md")
cat(sprintf("%d of %d figures reproduced\n", sum(v$match), nrow(v)))
