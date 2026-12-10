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
v <- do.call(rbind, rows)
v$digits <- ifelse(v$unit == "soles", 0, 1)
v$match <- round(v$faperu, v$digits) == round(v$inei, v$digits)
v$gap <- abs(v$faperu - v$inei)
dir.create("validation", showWarnings = FALSE)
write.csv(v, "validation/validation.csv", row.names = FALSE)

# The report.
fmt <- function(x, d) formatC(x, format = "f", digits = d)
by_ind <- split(v, factor(v$indicator, levels = ind$id))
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
                      nrow(x), sum(x$match), fmt(max(x$gap), if (x$unit[1] == "soles") 1 else 2),
                      if (x$unit[1] == "soles") "soles" else "points"))
}
md <- c(md, "", "## Every figure", "")
for (x in by_ind) {
  if (!nrow(x)) next
  d <- x$digits[1]
  md <- c(md, sprintf("### `%s`", x$indicator[1]), "",
          "| Year | Domain | faperu | INEI | Match | Source |", "|---:|---|---:|---:|:---:|---|")
  x <- x[order(-x$year, match(x$domain, c("national", "urban", "rural"))), ]
  src <- sub(",?\\s*(https?://\\S+)$", "", x$source)
  url <- regmatches(x$source, regexpr("https?://\\S+$", x$source))
  link <- ifelse(grepl("https?://", x$source), sprintf("[%s](%s)", src, sub(".*(https?://\\S+)$", "\\1", x$source)), src)
  md <- c(md, sprintf("| %d | %s | %s | %s | %s | %s |", x$year, x$domain, fmt(x$faperu, d + 1), fmt(x$inei, d),
                      ifelse(x$match, "yes", "**no**"), link), "")
}
writeLines(md, "VALIDATION.md")
cat(sprintf("%d of %d figures reproduced\n", sum(v$match), nrow(v)))
