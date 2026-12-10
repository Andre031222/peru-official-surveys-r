# How each ready indicator is built from the INEI files. Every recipe takes
# the year and the cache and returns the design plus the 0/1 variable.

.recipe_enaho_poverty <- function(year, cache, extreme = FALSE) {
  s <- fa_read("enaho", year, "34", file = sprintf("Sumaria-%d\\.", year),
                       series = "anual", cache = cache)
  s <- as.data.frame(s)
  # Poverty is a share of people, so the household weight goes times household size.
  s$fa_w <- .num(s$factor07) * .num(s$mieperho)
  pov <- .num(s$pobreza)
  s$fa_y <- if (extreme) as.numeric(pov == 1) else as.numeric(pov %in% 1:2)
  # ENAHO strata 1 to 5 are urban, 6 to 8 rural.
  s$area <- ifelse(.num(s$estrato) <= 5, 1, 2)
  .design(s, "enaho", weight = "fa_w")
}

# Foster-Greer-Thorbecke: the mean over people of ((z - y) / z)^alpha for the
# poor, with y the monthly spending per person and z the poverty line, both
# in the prices of the household's area (INEI, informe tecnico de pobreza).
.recipe_enaho_fgt <- function(year, cache, alpha = 1) {
  s <- .enaho_sumaria(year, cache)
  y <- .num(s$gashog2d) / (12 * .num(s$mieperho))
  z <- .num(s$linea)
  s$fa_y <- pmax(0, (z - y) / z)^alpha
  .design(s, "enaho", weight = "fa_w")
}

# Spending or income per person per month at Lima prices: the yearly
# household value over 12, household size and the spatial deflator LD.
# INEI reports spending with GASHOG2D and income with the gross INGHOG1D.
.recipe_enaho_real <- function(year, cache, var) {
  s <- .enaho_sumaria(year, cache)
  s$fa_y <- .num(s[[var]]) / (12 * .num(s$mieperho) * .num(s$ld))
  .design(s, "enaho", weight = "fa_w")
}

.enaho_sumaria <- function(year, cache) {
  s <- fa_read("enaho", year, "34", file = sprintf("Sumaria-%d\\.", year),
               series = "anual", cache = cache)
  s <- as.data.frame(s)
  s$fa_w <- .num(s$factor07) * .num(s$mieperho)
  s$area <- ifelse(.num(s$estrato) <= 5, 1, 2)
  s
}

.recipe_epen <- function(year, cache, what) {
  cat <- fa_catalog("epen", year)
  hit <- cat[cat$series == "departamentos" & grepl("^Anual", cat$period), , drop = FALSE]
  if (nrow(hit) != 1L) .abort("not_available", "No annual EPEN department file for %d.", year)
  e <- fa_read("epen", year, hit$module, series = "departamentos",
                       period = "^Anual", cache = cache)
  e <- as.data.frame(e)
  ocup <- .num(e$ocup300)
  if (what == "unemployment") {
    # Open unemployment over the labour force (employed 1, unemployed 2).
    e <- e[ocup %in% 1:2, , drop = FALSE]
    e$fa_y <- as.numeric(.num(e$ocup300) == 2)
  } else {
    e <- e[ocup %in% 1 & !is.na(e$informal_p), , drop = FALSE]
    e$fa_y <- as.numeric(.num(e$informal_p) == 1)
  }
  .design(e, "epen")
}

.recipe_endes_anaemia <- function(year, cache, criterion) {
  read <- function(module, file) {
    x <- fa_read("endes", year, module, file = file, cache = cache)
    x <- as.data.frame(lapply(x, function(v) if (is.character(v)) v else .num(v)),
                       stringsAsFactors = FALSE)
    x
  }
  # INEI renumbered the ENDES modules in 2020 (64 and 74 became 1629 and
  # 1638), so they are found by name.
  hh <- .module_named("endes", year, "Caracteristicas del Hogar")
  an <- .module_named("endes", year, "Peso y talla")
  r6 <- read(an, "^RECH6")
  r0 <- read(hh, "^RECH0")
  r1 <- read(hh, "^RECH1[._]")
  var <- if (criterion == "who2024") "hc57a" else "hc57"
  if (!var %in% names(r6)) .abort("not_available", "ENDES %d has no %s.", year, toupper(var))
  r1$hc0 <- r1$hvidx
  keep0 <- intersect(c("hhid", "hv001", "hv005", "hv005x", "hv022", "hv024", "hv025", "ubigeo"), names(r0))
  m <- merge(r6, r0[, keep0], by = "hhid")
  m <- merge(m, r1[, c("hhid", "hc0", "hv103")], by = c("hhid", "hc0"), all.x = TRUE)
  # Children 6 to 35 months who slept in the house the night before, with a valid test.
  m <- m[m$hc1 >= 6 & m$hc1 <= 35 & m$hv103 %in% 1 & m[[var]] %in% 1:4, , drop = FALSE]
  m$fa_y <- as.numeric(m[[var]] %in% 1:3)
  # INEI's technical sheets give a child weight for these indicators in two
  # rounds: HV005A (2020, child measurements) and HV005X (2015, children
  # under 5). Elsewhere it is the household weight.
  w <- intersect(c("hv005a", "hv005x", "hv005"), names(m))[1]
  .design(m, "endes", weight = w)
}

.recipe_ena_women <- function(year, cache) {
  # The chapter on the producer has a new module code in every round.
  a <- as.data.frame(fa_read("ena", year, .module_named("ena", year, "PRODUCTOR/A AGROPECUARIO/A Y SU FAMILIA"),
                             cache = cache))
  if (is.null(a$p1102) || is.null(a$p1103)) {
    .abort("not_available", "ENA %d has no P1102 and P1103 in the producer chapter.", year)
  }
  # Producers who answered (P1102 == 1). Agricultural firms (CODIGO 2) are
  # another frame and have no sex; older files mark them only by an empty
  # stratum.
  firm <- if (!is.null(a$codigo)) .num(a$codigo) %in% 2 else
    trimws(as.character(unclass(a$estrato))) %in% c("", NA)
  a <- a[.num(a$p1102) %in% 1 & !firm, , drop = FALSE]
  a <- a[!is.na(a$p1103), , drop = FALSE]
  a$fa_y <- as.numeric(.num(a$p1103) == 2)
  .design(a, "ena")
}

.design <- function(data, survey, ...) {
  if (nrow(data) == 0L) .abort("empty", "No cases left for the indicator.")
  # fa_estimate() handles strata with a single cluster, so that warning is noise here.
  withCallingHandlers(
    suppressMessages(fa_design(data, survey, ...)),
    faperu_warning_design = function(w) {
      if (grepl("single cluster", conditionMessage(w))) invokeRestart("muffleWarning")
    }
  )
}

# Code of the one module of a year whose name matches `pattern`.
.module_named <- function(survey, year, pattern) {
  cat <- fa_catalog(survey, year)
  hit <- cat$module[grepl(pattern, cat$name, ignore.case = TRUE, fixed = FALSE)]
  if (length(hit) != 1L) {
    .abort("not_available", "No single %s module named \"%s\" in %d.", toupper(survey), pattern, as.integer(year))
  }
  as.character(hit)
}
