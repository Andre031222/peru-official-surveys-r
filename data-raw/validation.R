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
v <- do.call(rbind, rows)
v$digits <- ifelse(v$unit %in% c("soles", "people"), 0, 1)
v$match <- round(v$faperu, v$digits) == round(v$inei, v$digits)
v$gap <- abs(v$faperu - v$inei)
dir.create("validation", showWarnings = FALSE)
write.csv(v, "validation/validation.csv", row.names = FALSE)

# The report.
fmt <- function(x, d) formatC(x, format = "f", digits = d)
by_ind <- split(v, factor(v$indicator, levels = c(ind$id, "poblacion_censada")))
md <- c(
  "# Validation against official INEI figures",
  "",
  sprintf("faperu %s reproduces **%d of %d** figures that INEI published, at the decimal INEI printed.",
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
writeLines(md, "VALIDATION.md")
cat(sprintf("%d of %d figures reproduced\n", sum(v$match), nrow(v)))
