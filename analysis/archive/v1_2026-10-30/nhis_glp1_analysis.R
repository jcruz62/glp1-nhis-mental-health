# =============================================================================
# GLP-1 use and mental health, NHIS 2024 and 2025 (adult files)
# Author: Jade (student analyst), PI: Dennis R. Trinidad
#
# What this script does, in order:
#   0. Settings you may need to change
#   1. Load each year's adult CSV and keep the variables we need
#   2. Recode (exposure, mental health measures, covariates)
#   3. Build the survey design for 2024, 2025, and pooled 2024-2025
#   4. Data checks: sample sizes, missingness, check against NCHS published values
#   5. Descriptive table: weighted % using GLP-1s by group (with small-cell flags)
#   6. Logistic regression: unadjusted, adjusted, team replication
#   7. Sensitivity analyses
#   8. Figures
#   9. Save everything to output/
#
# Every estimate uses the survey design (weights + strata + PSU).
# Subgroups are analyzed by subsetting the DESIGN object, not the data frame,
# so standard errors stay correct.
#
# NOTE: This script was written and code-reviewed but not yet run in R
# by its author (no R was available in the drafting environment).
# The recodes and survey design were checked separately against the real
# 2024 file: weighted estimates match NCHS Data Brief 537 exactly.
# =============================================================================


# ---- 0. Settings ------------------------------------------------------------

DATA_DIR <- "data"   # folder holding adult24.csv and adult25.csv
FILES <- c("2024" = "adult24.csv",  # from adult24csv.zip, NHIS 2024 documentation page
           "2025" = "adult25.csv")  # from adult25csv.zip, NHIS 2025 documentation page
OUT_DIR <- "output"

# Pooling choice (JADE: check the 2025 Survey Description, "Variance estimation"
# section). FALSE = treat PSTRAT/PPSU codes as the same design units in both
# years (correct if NCHS says the codes are consistent across 2024-2025).
# TRUE = make strata year-specific. See the write-up, Assumption A6.
POOL_YEAR_SPECIFIC_STRATA <- FALSE

# Thresholds for positive screens (standard published cut points)
PHQ8_CUT <- 10
GAD7_CUT <- 10

suppressPackageStartupMessages({
  library(survey)
  library(dplyr)
  library(ggplot2)
})

# A stratum with only one PSU in a subgroup would break variance estimation.
# "adjust" centers that PSU at the grand mean (the usual conservative choice).
options(survey.lonely.psu = "adjust")

dir.create(OUT_DIR, showWarnings = FALSE)


# ---- 1. Load ----------------------------------------------------------------

# Variables the analysis cannot run without
REQUIRED <- c("WTFA_A", "PSTRAT", "PPSU",          # survey design
              "DIBEV_A", "PREDIB_A", "DIBGLP_A",   # diabetes, prediabetes, GLP-1
              "DEPEV_A", "ANXEV_A",                # ever told depression / anxiety
              "AGEP_A", "SEX_A", "HISPALLP_A", "EDUCP_A", "BMICAT_A")

# Variables used if present (some are year-specific)
OPTIONAL <- c("COVER_A", "COVER65_A", "POVRATTC_A",   # insurance, income
              "DIBINS_A", "DIBPILL_A",                # insulin now, diabetes pills now
              paste0("PHQ8", 1:8, "_A"), "PHQCAT_A",  # PHQ-8 items (2025 rotating content)
              paste0("GAD7", 1:7, "_A"), "GADCAT_A")  # GAD-7 items
URBAN_CANDIDATES <- c("URBRRL23", "URBRRL")           # name may differ by year

read_year <- function(year, file) {
  path <- file.path(DATA_DIR, file)
  if (!file.exists(path)) stop("Missing file: ", path,
                               "\nDownload and unzip it into ", DATA_DIR, "/")
  d <- read.csv(path)
  names(d) <- toupper(names(d))
  cat("\n", year, ": loaded", nrow(d), "rows,", ncol(d), "columns\n")

  miss <- setdiff(REQUIRED, names(d))
  if (length(miss) > 0) stop(year, " is missing required variables: ",
                             paste(miss, collapse = ", "),
                             "\nCheck that year's codebook for renamed variables.")

  urb <- intersect(URBAN_CANDIDATES, names(d))[1]
  if (is.na(urb)) stop(year, ": no urban/rural variable found (tried ",
                       paste(URBAN_CANDIDATES, collapse = ", "), ")")
  d$URBAN_RAW <- d[[urb]]
  cat("   urban/rural variable used:", urb, "\n")

  # Optional variables that are absent become NA so later code still runs
  for (v in setdiff(OPTIONAL, names(d))) d[[v]] <- NA
  absent <- OPTIONAL[sapply(OPTIONAL, function(v) all(is.na(d[[v]])))]
  if (length(absent) > 0) cat("   not present (set to NA):", paste(absent, collapse = ", "), "\n")

  d <- d[, c(REQUIRED, OPTIONAL, "URBAN_RAW")]
  d$YEAR <- as.integer(year)
  d
}

raw <- lapply(names(FILES), function(y) read_year(y, FILES[[y]]))
names(raw) <- names(FILES)


# ---- 2. Recode --------------------------------------------------------------
# NHIS convention: 1 = Yes, 2 = No, 7 = Refused, 8 = Not ascertained,
# 9 = Don't know. 7/8/9 (and 97/98/99 for two-digit items) become NA.

yes_no <- function(x) ifelse(x == 1, 1, ifelse(x == 2, 0, NA))

# PHQ/GAD items: score each item 0-3. NHIS has stored these as 1-4 in past
# years; this detects the coding instead of assuming it.
score_items <- function(d, items, label) {
  m <- as.matrix(d[, items])
  valid <- m[m %in% 0:4]
  if (length(valid) == 0) return(rep(NA_real_, nrow(d)))
  offset <- if (0 %in% valid) 0 else 1
  cat("   ", label, "items coded", if (offset == 1) "1-4 (subtracting 1)" else "0-3", "\n")
  m[!(m %in% 0:4)] <- NA
  m <- m - offset
  rowSums(m)   # NA if any item is missing (no partial-score imputation)
}

recode_year <- function(d) {
  out <- d %>%
    mutate(
      # Populations. GLP-1 question universe = prediabetes and/or diabetes.
      dm        = yes_no(DIBEV_A),
      predm     = yes_no(PREDIB_A),
      pop_dm    = as.integer(dm %in% 1),
      pop_predm_dm = as.integer(dm %in% 1 | predm %in% 1),

      # Exposure: "Other than insulin, are you taking any injectable
      # medications to lower your blood sugar or lose weight?"
      glp1      = yes_no(DIBGLP_A),

      # Mental health: ever told by a doctor (both years)
      dep_ever  = yes_no(DEPEV_A),
      anx_ever  = yes_no(ANXEV_A),

      # Covariates
      age = ifelse(AGEP_A %in% 18:85, AGEP_A, NA),     # 85 = 85+; 97-99 missing
      age4 = cut(age, c(17, 29, 49, 64, Inf),
                 labels = c("18-29", "30-49", "50-64", "65+")),
      # 18-29 is tiny among adults with diabetes (n = 36 in 2024), so the
      # primary models combine 18-49
      age3 = cut(age, c(17, 49, 64, Inf), labels = c("18-49", "50-64", "65+")),
      sex  = factor(case_when(SEX_A == 1 ~ "Male", SEX_A == 2 ~ "Female"),
                    levels = c("Male", "Female")),
      race = factor(case_when(
        HISPALLP_A == 2 ~ "NH White",
        HISPALLP_A == 1 ~ "Hispanic",
        HISPALLP_A == 3 ~ "NH Black",
        HISPALLP_A == 4 ~ "NH Asian",
        HISPALLP_A == 5 ~ "NH AIAN",
        HISPALLP_A %in% 6:7 ~ "NH Other/multiple"),
        levels = c("NH White", "Hispanic", "NH Black", "NH Asian", "NH AIAN",
                   "NH Other/multiple")),
      educ = factor(case_when(
        EDUCP_A %in% 0:4  ~ "HS or less",
        EDUCP_A %in% 5:7  ~ "Some college/AA",
        EDUCP_A %in% 8:11 ~ "College grad+"),
        levels = c("HS or less", "Some college/AA", "College grad+")),
      bmi4 = factor(case_when(
        BMICAT_A == 1 ~ "Underweight", BMICAT_A == 2 ~ "Healthy",
        BMICAT_A == 3 ~ "Overweight",  BMICAT_A == 4 ~ "Obese"),
        levels = c("Healthy", "Underweight", "Overweight", "Obese")),
      # Underweight has n = 20-40; primary models combine it with healthy
      bmi3 = factor(case_when(
        BMICAT_A %in% 1:2 ~ "Under/healthy",
        BMICAT_A == 3 ~ "Overweight", BMICAT_A == 4 ~ "Obese"),
        levels = c("Under/healthy", "Overweight", "Obese")),
      urban = factor(case_when(URBAN_RAW %in% 1:3 ~ "Metro",
                               URBAN_RAW == 4 ~ "Nonmetro"),
                     levels = c("Metro", "Nonmetro")),

      # Insurance. JADE: confirm these codes in each year's codebook
      # (COVER_A for <65, COVER65_A for 65+). See Assumption A8.
      ins_u65 = factor(case_when(
        age < 65 & COVER_A == 1 ~ "Private",
        age < 65 & COVER_A == 2 ~ "Medicaid/other public",
        age < 65 & COVER_A == 3 ~ "Other coverage",
        age < 65 & COVER_A == 4 ~ "Uninsured"),
        levels = c("Private", "Medicaid/other public", "Other coverage", "Uninsured")),
      ins_65 = factor(case_when(
        age >= 65 & COVER65_A == 1 ~ "Private",
        age >= 65 & COVER65_A == 2 ~ "Dual eligible",
        age >= 65 & COVER65_A %in% 3:4 ~ "Medicare only/Advantage",
        age >= 65 & COVER65_A == 5 ~ "Other coverage",
        age >= 65 & COVER65_A == 6 ~ "Uninsured"),
        levels = c("Private", "Dual eligible", "Medicare only/Advantage",
                   "Other coverage", "Uninsured")),
      # One insurance variable for models (all ages)
      ins4 = factor(case_when(
        ins_u65 == "Private" | ins_65 == "Private" ~ "Private",
        ins_u65 == "Medicaid/other public" |
          ins_65 %in% c("Dual eligible", "Medicare only/Advantage") ~ "Public",
        ins_u65 == "Other coverage" | ins_65 == "Other coverage" ~ "Other",
        ins_u65 == "Uninsured" | ins_65 == "Uninsured" ~ "Uninsured"),
        levels = c("Private", "Public", "Other", "Uninsured")),

      # Family income as % of federal poverty level (POVRATTC_A is a ratio;
      # NCHS imputes missing income in this variable)
      pov4 = factor(case_when(
        POVRATTC_A < 1 ~ "<100% FPL", POVRATTC_A < 2 ~ "100-199% FPL",
        POVRATTC_A < 4 ~ "200-399% FPL", POVRATTC_A >= 4 ~ "400%+ FPL"),
        levels = c("<100% FPL", "100-199% FPL", "200-399% FPL", "400%+ FPL")),

      # Other diabetes treatment (asked of adults with diabetes)
      insulin = yes_no(DIBINS_A),
      dmpills = yes_no(DIBPILL_A)
    )

  # PHQ-8 and GAD-7 (only when the items exist, which should be 2025)
  phq_items <- paste0("PHQ8", 1:8, "_A")
  gad_items <- paste0("GAD7", 1:7, "_A")
  out$phq8 <- score_items(out, phq_items, "PHQ-8")
  out$gad7 <- score_items(out, gad_items, "GAD-7")
  out$phq_pos <- ifelse(is.na(out$phq8), NA, as.integer(out$phq8 >= PHQ8_CUT))
  out$gad_pos <- ifelse(is.na(out$gad7), NA, as.integer(out$gad7 >= GAD7_CUT))

  # Cross-check our score against NCHS's own category recode, if present.
  # NCHS PHQCAT_A/GADCAT_A: 3 = moderate, 4 = severe (score >= 10).
  if (any(!is.na(out$PHQCAT_A)) && any(!is.na(out$phq_pos))) {
    cat("   PHQ-8 check (rows = our >=10 screen, cols = NCHS PHQCAT_A):\n")
    print(table(ours = out$phq_pos, nchs = out$PHQCAT_A, useNA = "ifany"))
  }
  if (any(!is.na(out$GADCAT_A)) && any(!is.na(out$gad_pos))) {
    cat("   GAD-7 check (rows = our >=10 screen, cols = NCHS GADCAT_A):\n")
    print(table(ours = out$gad_pos, nchs = out$GADCAT_A, useNA = "ifany"))
  }
  out
}

dat <- lapply(names(raw), function(y) { cat("\nRecoding", y, "\n"); recode_year(raw[[y]]) })
names(dat) <- names(raw)

# Raw-code checks: catches coding surprises (e.g., a new code in 2025)
for (y in names(dat)) {
  cat("\n---- Raw code frequencies,", y, "----\n")
  for (v in c("DIBGLP_A", "DEPEV_A", "ANXEV_A", "COVER_A", "COVER65_A", "URBAN_RAW")) {
    cat(v, ": "); print(table(dat[[y]][[v]], useNA = "ifany"))
  }
}

# Sanity check that motivated the audit: anxiety/depression should be a
# minority among adults with diabetes (the team's diabetes table had ~79%).
for (y in names(dat)) {
  d <- dat[[y]][dat[[y]]$pop_dm == 1, ]
  cat("\n", y, "share 'yes' among diabetes (unweighted): anxiety",
      round(mean(d$anx_ever, na.rm = TRUE), 3), " depression",
      round(mean(d$dep_ever, na.rm = TRUE), 3), "\n")
}


# ---- 3. Survey designs ------------------------------------------------------

make_design <- function(d, wt = "WTFA_A", strata = "PSTRAT") {
  d <- d[!is.na(d[[wt]]) & d[[wt]] > 0, ]
  svydesign(ids = ~PPSU, strata = as.formula(paste0("~", strata)),
            weights = as.formula(paste0("~", wt)), nest = TRUE, data = d)
}

# Pooled file: stack the years and divide weights by the number of years, so
# the pooled weights represent an average annual population (NCHS guidance).
pooled <- bind_rows(dat) %>%
  mutate(WT_POOL = WTFA_A / length(dat),
         PSTRAT_POOL = if (POOL_YEAR_SPECIFIC_STRATA) YEAR * 1000 + PSTRAT else PSTRAT,
         year_f = factor(YEAR))

designs <- list(
  "2024"   = make_design(dat[["2024"]]),
  "2025"   = make_design(dat[["2025"]]),
  "Pooled" = make_design(pooled, wt = "WT_POOL", strata = "PSTRAT_POOL")
)
for (k in names(designs)) cat(k, ": design df =", degf(designs[[k]]), "\n")


# ---- 4. Data checks ---------------------------------------------------------

POPS <- c(pop_dm = "Adults with diagnosed diabetes",
          pop_predm_dm = "Adults with prediabetes or diabetes")

# 4a. Analytic sample sizes (unweighted), with every step printed
flow <- bind_rows(lapply(names(dat), function(y) {
  d <- dat[[y]]
  data.frame(
    year = y,
    step = c("All sample adults", "Prediabetes or diabetes", "  with GLP-1 answer",
             "Diagnosed diabetes", "  with GLP-1 answer",
             "  ...and complete primary covariates + depression"),
    n = c(nrow(d), sum(d$pop_predm_dm), sum(d$pop_predm_dm == 1 & !is.na(d$glp1)),
          sum(d$pop_dm), sum(d$pop_dm == 1 & !is.na(d$glp1)),
          sum(d$pop_dm == 1 & complete.cases(d[, c("glp1", "dep_ever", "age3", "sex",
                                                    "race", "educ", "bmi3", "urban")])))
  )
}))
print(flow)

# 4b. Missingness among the diabetes population (unweighted %)
miss_vars <- c("glp1", "dep_ever", "anx_ever", "phq8", "gad7", "age", "sex", "race",
               "educ", "bmi3", "urban", "ins4", "pov4", "insulin", "dmpills")
missing_tab <- bind_rows(lapply(names(dat), function(y) {
  d <- dat[[y]][dat[[y]]$pop_dm == 1, ]
  data.frame(year = y, variable = miss_vars,
             pct_missing = sapply(miss_vars, function(v) round(100 * mean(is.na(d[[v]])), 1)))
}))
rownames(missing_tab) <- NULL
print(missing_tab)

# 4c. Correctness check: our weighted 2024 estimates vs NCHS Data Brief 537
# (GLP-1 injectable use among adults with diagnosed diabetes, 2024).
# Published values are typed from the brief; our values are computed.
nchs_db537 <- data.frame(
  group = c("Overall", "Men", "Women", "50-64", "65+", "NH Asian", "Obese"),
  published_pct = c(26.5, 25.9, 27.2, 33.3, 20.8, 12.1, 32.4)
)
d24_dm <- subset(designs[["2024"]], pop_dm == 1 & !is.na(glp1))
est_pct <- function(des) round(100 * as.numeric(coef(svymean(~glp1, des))), 1)
nchs_db537$our_pct <- c(
  est_pct(d24_dm),
  est_pct(subset(d24_dm, sex == "Male")),
  est_pct(subset(d24_dm, sex == "Female")),
  est_pct(subset(d24_dm, age4 == "50-64")),
  est_pct(subset(d24_dm, age4 == "65+")),
  est_pct(subset(d24_dm, race == "NH Asian")),
  est_pct(subset(d24_dm, bmi4 == "Obese"))
)
nchs_db537$difference <- nchs_db537$our_pct - nchs_db537$published_pct
cat("\nCheck against NCHS Data Brief 537 (should differ by <= ~0.5 points):\n")
print(nchs_db537)
if (any(abs(nchs_db537$difference) > 1))
  warning("Weighted 2024 estimates differ from NCHS by >1 point. Check recodes and design before trusting anything else.")


# ---- 5. Descriptive table ---------------------------------------------------
# Weighted % using GLP-1s (with 95% Korn-Graubard CI, the method NCHS uses)
# within each group, plus unweighted n.
#
# Reliability flag follows NCHS presentation standards for proportions:
# unreliable if effective n < 30, or CI width >= 30 points, or
# (CI width > 5 points AND relative CI width > 130%).

DESC_VARS <- c(age4 = "Age group", sex = "Sex", race = "Race/ethnicity",
               educ = "Education", bmi4 = "BMI category", urban = "Urban/rural",
               ins_u65 = "Insurance (<65)", ins_65 = "Insurance (65+)",
               pov4 = "Family income", dep_ever = "Ever told depression",
               anx_ever = "Ever told anxiety", phq_pos = "PHQ-8 >= 10",
               gad_pos = "GAD-7 >= 10")

prop_row <- function(des_sub, n_unw, n_users) {
  if (n_unw < 2 || n_users == 0 || n_users == n_unw) {
    return(data.frame(pct = 100 * n_users / max(n_unw, 1), lo = NA, hi = NA, n_eff = NA))
  }
  ci <- svyciprop(~glp1, des_sub, method = "beta")
  p  <- as.numeric(ci)
  se <- sqrt(as.numeric(attr(ci, "var")))
  lim <- as.numeric(attr(ci, "ci"))
  data.frame(pct = 100 * p, lo = 100 * lim[1], hi = 100 * lim[2],
             n_eff = if (se > 0) p * (1 - p) / se^2 else NA)
}

nchs_flag <- function(pct, lo, hi, n_eff, n_unw) {
  width <- hi - lo
  rel <- ifelse(pct > 0, width / pct, Inf)
  flag <- is.na(width) | n_unw < 30 | (!is.na(n_eff) & n_eff < 30) |
          width >= 30 | (width > 5 & rel > 1.30)
  ifelse(flag, "Unreliable", "")
}

desc_table <- function(design, pop) {
  base <- subset(design, get(pop) == 1 & !is.na(glp1))
  dv <- base$variables[base$prob < Inf, ]   # rows actually in the subgroup
  rows <- list()

  overall <- prop_row(base, nrow(dv), sum(dv$glp1))
  rows[[1]] <- data.frame(variable = "Overall", level = "All", n = nrow(dv),
                          users = sum(dv$glp1), overall)

  for (v in names(DESC_VARS)) {
    x <- dv[[v]]
    if (all(is.na(x))) next                 # e.g., PHQ-8 in 2024
    lvls <- if (is.factor(x)) levels(x) else sort(unique(na.omit(x)), decreasing = TRUE)
    for (l in lvls) {
      keep <- !is.na(x) & x == l
      n_unw <- sum(keep); users <- sum(dv$glp1[keep])
      if (n_unw == 0) next
      sub <- subset(base, !is.na(get(v)) & get(v) == l)
      lab <- if (is.factor(x)) l else ifelse(l == 1, "Yes", "No")
      rows[[length(rows) + 1]] <- data.frame(variable = DESC_VARS[[v]], level = lab,
                                             n = n_unw, users = users,
                                             prop_row(sub, n_unw, users))
    }
  }
  out <- bind_rows(rows)
  # NCHS caps effective sample size at the actual sample size
  out$n_eff <- pmin(out$n_eff, out$n)
  out$flag <- nchs_flag(out$pct, out$lo, out$hi, out$n_eff, out$n)
  out$pct_ci <- ifelse(is.na(out$lo), sprintf("%.1f", out$pct),
                       sprintf("%.1f (%.1f-%.1f)", out$pct, out$lo, out$hi))
  out
}

table1 <- list()
for (k in names(designs)) for (pop in names(POPS)) {
  cat("Descriptive table:", k, pop, "\n")
  table1[[paste(k, pop, sep = "|")]] <- desc_table(designs[[k]], pop)
}

# Unweighted version for 2024 (to show how the team's numbers were produced)
unweighted_2024 <- dat[["2024"]] %>%
  filter(pop_predm_dm == 1, !is.na(glp1)) %>%
  group_by(sex) %>%
  summarise(n = n(), users = sum(glp1), unweighted_pct = round(100 * mean(glp1), 2),
            .groups = "drop")


# ---- 6. Logistic regression -------------------------------------------------
# Main direction follows the team and Dr. Trinidad's question:
#   GLP-1 use (outcome) ~ mental health measure (+ covariates)
# "Who uses GLP-1s, and do mental health differences hold after accounting for
# sociodemographics?" The reverse direction is a sensitivity analysis (7b).
#
# quasibinomial() gives the same estimates as binomial() but avoids the
# harmless "non-integer #successes" warning that survey weights cause.

COV_PRIMARY  <- c("age3", "sex", "race", "educ", "bmi3", "urban")
COV_TEAM     <- c("age4", "sex", "race", "educ", "bmi4", "urban")   # replication
COV_EXTENDED <- c(COV_PRIMARY, "ins4", "pov4")

MH_BY_DESIGN <- list("2024" = c("dep_ever", "anx_ever"),
                     "2025" = c("dep_ever", "anx_ever", "phq_pos", "gad_pos"),
                     "Pooled" = c("dep_ever", "anx_ever"))
MH_LABELS <- c(dep_ever = "Ever told depression", anx_ever = "Ever told anxiety",
               phq_pos = "PHQ-8 >= 10", gad_pos = "GAD-7 >= 10")

# Fit one survey logistic model on a subgroup with complete data
fit_svy <- function(design, pop, outcome, terms, extra_keep = TRUE) {
  vars <- c(outcome, terms)
  vars_plain <- gsub(":.*", "", vars)       # strip interaction terms
  dv <- design$variables
  keep <- dv[[pop]] == 1 & complete.cases(dv[, unique(vars_plain), drop = FALSE]) & extra_keep
  sub <- subset(design, keep)
  f <- as.formula(paste(outcome, "~", paste(terms, collapse = " + ")))
  fit <- svyglm(f, design = sub, family = quasibinomial())
  attr(fit, "n_unweighted") <- sum(keep & design$prob < Inf, na.rm = TRUE)
  fit
}

# Odds ratio, 95% CI (t-based with design df), p-value for one term
or_row <- function(fit, term) {
  co <- summary(fit)$coefficients
  if (!term %in% rownames(co)) return(data.frame(OR = NA, lo = NA, hi = NA, p = NA))
  b <- co[term, 1]; se <- co[term, 2]; df <- fit$df.residual
  q <- qt(0.975, df)
  data.frame(OR = exp(b), lo = exp(b - q * se), hi = exp(b + q * se), p = co[term, 4])
}

# Full coefficient table (all ORs) for one model
or_table <- function(fit) {
  co <- summary(fit)$coefficients
  co <- co[rownames(co) != "(Intercept)", , drop = FALSE]
  q <- qt(0.975, fit$df.residual)
  data.frame(term = rownames(co), OR = exp(co[, 1]),
             lo = exp(co[, 1] - q * co[, 2]), hi = exp(co[, 1] + q * co[, 2]),
             p = co[, 4], row.names = NULL)
}

models <- list(); model_summary <- list()
for (k in names(designs)) {
  covs <- if (k == "Pooled") c(COV_PRIMARY, "year_f") else COV_PRIMARY
  for (pop in names(POPS)) {
    covs_pop <- if (pop == "pop_predm_dm") c(covs, "dm") else covs  # adjust for diabetes vs prediabetes
    for (mh in MH_BY_DESIGN[[k]]) {
      # Use the same people in unadjusted and adjusted models (complete on all)
      dv <- designs[[k]]$variables
      same_people <- complete.cases(dv[, c("glp1", mh, covs_pop)])
      specs <- list(unadjusted = mh, adjusted = c(mh, covs_pop))
      if (k != "Pooled") specs$team_replication <- c(mh, COV_TEAM)
      for (s in names(specs)) {
        id <- paste(k, pop, mh, s, sep = "|")
        fit <- tryCatch(fit_svy(designs[[k]], pop, "glp1", specs[[s]],
                                extra_keep = if (s == "team_replication") TRUE else same_people),
                        error = function(e) { message("Model failed: ", id, ": ", conditionMessage(e)); NULL })
        if (is.null(fit)) next
        models[[id]] <- fit
        model_summary[[id]] <- data.frame(design = k, pop = pop, mh = mh, model = s,
                                          n = attr(fit, "n_unweighted"), or_row(fit, mh))
      }
    }
  }
}
model_summary <- bind_rows(model_summary)
model_summary$mh_label <- MH_LABELS[model_summary$mh]
print(model_summary %>% mutate(across(c(OR, lo, hi), ~ round(.x, 2)), p = signif(p, 2)))


# ---- 7. Sensitivity analyses ------------------------------------------------
# All in adults with diagnosed diabetes (primary population).
sens <- list()
add_sens <- function(name, k, mh, fit, term = mh) {
  sens[[length(sens) + 1]] <<- data.frame(analysis = name, design = k, mh = mh,
                                          n = attr(fit, "n_unweighted"), or_row(fit, term))
}
for (k in names(designs)) {
  covs <- if (k == "Pooled") c(COV_PRIMARY, "year_f") else COV_PRIMARY
  for (mh in MH_BY_DESIGN[[k]]) {
    # 7a. Extra confounders: insurance, income, and other diabetes treatment
    #     (insulin, pills) as markers of diabetes severity/management.
    f <- tryCatch(fit_svy(designs[[k]], "pop_dm", "glp1",
                          c(mh, COV_EXTENDED, if (k == "Pooled") "year_f",
                            "insulin", "dmpills")),
                  error = function(e) NULL)
    if (!is.null(f)) add_sens("7a. + insurance, income, insulin, pills", k, mh, f)

    # 7b. Reverse direction: mental health (outcome) ~ GLP-1 + covariates.
    #     Matches the framing "is GLP-1 use associated with depression/anxiety?"
    f <- tryCatch(fit_svy(designs[[k]], "pop_dm", mh, c("glp1", covs)),
                  error = function(e) NULL)
    if (!is.null(f)) add_sens("7b. Reverse: MH outcome ~ GLP-1", k, mh, f, term = "glp1")

    # 7c. Effect modification by sex (raised at the Oct 16 meeting):
    #     stratified ORs plus a Wald test of the mh x sex interaction
    for (sx in c("Male", "Female")) {
      f <- tryCatch(fit_svy(designs[[k]], "pop_dm", "glp1",
                            c(mh, setdiff(covs, "sex")),
                            extra_keep = designs[[k]]$variables$sex %in% sx),
                    error = function(e) NULL)
      if (!is.null(f)) add_sens(paste0("7c. Sex-stratified: ", sx), k, mh, f)
    }
    f_int <- tryCatch(fit_svy(designs[[k]], "pop_dm", "glp1",
                              c(mh, covs, paste0(mh, ":sex"))),
                      error = function(e) NULL)
    if (!is.null(f_int)) {
      tt <- regTermTest(f_int, as.formula(paste0("~", mh, ":sex")))
      sens[[length(sens) + 1]] <- data.frame(
        analysis = "7c. Interaction p-value (mh x sex)", design = k, mh = mh,
        n = attr(f_int, "n_unweighted"), OR = NA, lo = NA, hi = NA,
        p = as.numeric(tt$p))
    }

    # 7d. Unweighted logistic regression (what the team's SPSS output did).
    #     Shows how much weighting changes the answer. Not for inference.
    dv <- designs[[k]]$variables
    dv <- dv[dv$pop_dm == 1 & complete.cases(dv[, c("glp1", mh, covs)]), ]
    f <- glm(as.formula(paste("glp1 ~", paste(c(mh, covs), collapse = " + "))),
             data = dv, family = binomial())
    co <- summary(f)$coefficients[mh, ]
    sens[[length(sens) + 1]] <- data.frame(
      analysis = "7d. Unweighted (ignores design)", design = k, mh = mh, n = nrow(dv),
      OR = exp(co[1]), lo = exp(co[1] - 1.96 * co[2]), hi = exp(co[1] + 1.96 * co[2]),
      p = co[4])
  }
}
sens <- bind_rows(sens)
rownames(sens) <- NULL
sens$mh_label <- MH_LABELS[sens$mh]
print(sens %>% mutate(across(c(OR, lo, hi), ~ round(.x, 2)), p = signif(p, 2)))

# 7e. Continuous scores (2025): mean PHQ-8 and GAD-7 by GLP-1 use, diabetes pop
cont_scores <- NULL
d25 <- subset(designs[["2025"]], pop_dm == 1 & !is.na(glp1))
if (any(!is.na(d25$variables$phq8))) {
  cont_scores <- bind_rows(lapply(c("phq8", "gad7"), function(v) {
    m <- svyby(as.formula(paste0("~", v)), ~glp1, d25, svymean, na.rm = TRUE)
    data.frame(score = v, glp1 = m$glp1, mean = m[[v]], se = SE(m))
  }))
  print(cont_scores)
}


# ---- 8. Figures -------------------------------------------------------------

# 8a. Forest plot: unadjusted vs adjusted ORs, diabetes population
plot_or <- model_summary %>%
  filter(pop == "pop_dm", model %in% c("unadjusted", "adjusted")) %>%
  mutate(model = factor(model, levels = c("unadjusted", "adjusted"),
                        labels = c("Unadjusted", "Adjusted")),
         design = factor(design, levels = c("2024", "2025", "Pooled")))

fig_forest <- ggplot(plot_or, aes(x = OR, y = mh_label, color = model)) +
  geom_vline(xintercept = 1, linetype = "dashed", color = "grey50") +
  geom_pointrange(aes(xmin = lo, xmax = hi), position = position_dodge(width = 0.5)) +
  facet_wrap(~design, ncol = 1, scales = "free_y") +
  scale_x_log10() +
  scale_color_manual(values = c(Unadjusted = "#8C8C8C", Adjusted = "#1F5FA8")) +
  labs(x = "Odds ratio for GLP-1 use (log scale, 95% CI)", y = NULL, color = NULL,
       title = "Mental health and GLP-1 use, adults with diagnosed diabetes",
       subtitle = "Right of the dashed line = higher odds of GLP-1 use") +
  theme_minimal(base_size = 11) + theme(legend.position = "top")

# 8b. Weighted % using GLP-1s by group, 2024 vs 2025, diabetes population
plot_desc <- bind_rows(
  table1[["2024|pop_dm"]] %>% mutate(year = "2024"),
  table1[["2025|pop_dm"]] %>% mutate(year = "2025")) %>%
  filter(variable %in% c("Age group", "Sex", "Race/ethnicity", "BMI category",
                         "Ever told depression", "Ever told anxiety")) %>%
  mutate(label = paste(variable, level, sep = ": "),
         label = factor(label, levels = rev(unique(label))))

fig_desc <- ggplot(plot_desc, aes(x = pct, y = label, color = year)) +
  geom_pointrange(aes(xmin = lo, xmax = hi, shape = flag == "Unreliable", group = year),
                  position = position_dodge(width = 0.5)) +
  scale_shape_manual(values = c(`FALSE` = 16, `TRUE` = 1),
                     labels = c(`FALSE` = "Reliable", `TRUE` = "Unreliable (NCHS rules)"),
                     name = NULL) +   # named so it still works if only one level is present
  scale_color_manual(values = c(`2024` = "#8C8C8C", `2025` = "#1F5FA8")) +
  labs(x = "Weighted % using GLP-1 injectables (95% CI)", y = NULL, color = NULL,
       title = "GLP-1 use among adults with diagnosed diabetes") +
  theme_minimal(base_size = 11) + theme(legend.position = "top")

ggsave(file.path(OUT_DIR, "fig_forest.png"), fig_forest, width = 8, height = 7, dpi = 200)
ggsave(file.path(OUT_DIR, "fig_glp1_by_group.png"), fig_desc, width = 8, height = 8, dpi = 200)


# ---- 9. Save ---------------------------------------------------------------

for (nm in names(table1)) {
  write.csv(table1[[nm]], file.path(OUT_DIR, paste0("table1_", gsub("\\|", "_", nm), ".csv")),
            row.names = FALSE)
}
write.csv(model_summary, file.path(OUT_DIR, "model_summary.csv"), row.names = FALSE)
write.csv(sens, file.path(OUT_DIR, "sensitivity.csv"), row.names = FALSE)
write.csv(flow, file.path(OUT_DIR, "sample_flow.csv"), row.names = FALSE)
write.csv(missing_tab, file.path(OUT_DIR, "missingness.csv"), row.names = FALSE)
write.csv(nchs_db537, file.path(OUT_DIR, "check_vs_nchs_db537.csv"), row.names = FALSE)

# Full coefficient tables for the adjusted diabetes-population models
full_coefs <- bind_rows(lapply(grep("\\|pop_dm\\|.*\\|adjusted$", names(models), value = TRUE),
                               function(id) data.frame(model_id = id, or_table(models[[id]]))))
write.csv(full_coefs, file.path(OUT_DIR, "adjusted_model_coefficients.csv"), row.names = FALSE)

results <- list(flow = flow, missing = missing_tab, nchs_check = nchs_db537,
                table1 = table1, unweighted_2024 = unweighted_2024,
                model_summary = model_summary, full_coefs = full_coefs,
                sens = sens, cont_scores = cont_scores,
                fig_forest = fig_forest, fig_desc = fig_desc,
                settings = list(POOL_YEAR_SPECIFIC_STRATA = POOL_YEAR_SPECIFIC_STRATA,
                                PHQ8_CUT = PHQ8_CUT, GAD7_CUT = GAD7_CUT),
                session = sessionInfo())
saveRDS(results, file.path(OUT_DIR, "results.rds"))
cat("\nDone. Outputs in", OUT_DIR, "/\n")
