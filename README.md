# GLP-1 Use and Mental Health Among U.S. Adults with Diabetes

**Full write-up:** [REPORT.md](REPORT.md) (JAMA-style: key points, methods, results, limitations)

**Jade Cruz** · UC San Diego, Biostatistics MS · Student analyst with Dennis R. Trinidad, PhD, MPH (UCSD Herbert Wertheim School of Public Health)

## Research question
Among U.S. adults with diagnosed diabetes, **who uses GLP-1 medications**, are **depression and anxiety** associated with GLP-1 use, and do sociodemographic differences in use hold up after accounting for mental health?

## Data
**National Health Interview Survey (NHIS), 2024 and 2025 Sample Adult files.** NHIS is a nationally representative, cross-sectional household survey run by NCHS. All estimates use the survey **weights, strata and PSUs** so they describe U.S. adults with diabetes.

- GLP-1 use (`DIBGLP_A`): "Other than insulin, are you taking any injectable medications to lower your blood sugar or lose weight?" Asked only of adults with prediabetes or diabetes.
- Mental health: ever told depression (`DEPEV_A`) and anxiety (`ANXEV_A`) in both years; PHQ-8 and GAD-7 symptom screens (`PHQCAT_A`, `GADCAT_A`) in 2025 only.
- Full list: [docs/variable_map.md](docs/variable_map.md).

## Methods (short)
| Step | What was done |
|---|---|
| Population | Adults ≥18 with diagnosed diabetes who answered the GLP-1 question (n = 3,702 in 2024; 2,695 in 2025) |
| Outcome | GLP-1 use (yes/no) |
| Main explanatory variables | Ever told depression; ever told anxiety; PHQ-8 ≥10; GAD-7 ≥10 |
| Covariates | Age, sex, race and ethnicity, education, BMI category (NCHS `BMICAT_A`), urbanicity; survey year when pooled |
| Descriptives | Weighted percentages with Korn-Graubard 95% CIs |
| Models | Survey-weighted logistic regression (`survey::svyglm`, quasibinomial); subgroups analyzed as domains of the full design |
| Pooling | 2024 and 2025 stacked, weights divided by 2 |
| Sensitivity | Extra covariates (insurance, income, insulin, diabetes pills), prevalence ratios, sex-stratified models and interaction test, unweighted model, prediabetes-or-diabetes population |
| Validation | Weighted 2024 estimates match NCHS Data Brief 537 exactly; the team's earlier unweighted SPSS results were reproduced, then corrected step by step ([docs/validation.md](docs/validation.md)) |

## Key findings
- GLP-1 use among adults with diabetes rose from **26.5%** (95% CI 24.7-28.5) in 2024 to **29.9%** (27.7-32.1) in 2025.
- Use is highest with obesity and at ages 50-64, and lowest among non-Hispanic Asian adults and adults 65 and older.
- Adults ever told they had depression use GLP-1s more (unadjusted pooled OR 1.40, 1.20-1.64), but the association is not clear after adjustment (OR 1.12, 0.95-1.31). Anxiety and the 2025 PHQ-8/GAD-7 screens show no clear association.
- Sociodemographic differences in GLP-1 use are essentially unchanged after adding depression and anxiety (eg, obesity OR 2.39 vs 2.37).
- Cross-sectional data: associations, not causal effects.

## Repository layout
```
analysis/glp1_mental_health.Rmd   all data prep, tables and figures (knits to HTML)
results/tables.md                 every table from the report (Check, R1-R3, Tables 1-4, eTable 1)
results/glp1_mental_health.html   knitted report (download to view)
figures/                          Figures 1-3 from the knitted report
docs/variable_map.md              NHIS variables, years and coding
docs/validation.md                NCHS check, independent cross-check, reproduction of the team's 2024 results
data/raw/                         NHIS CSV files (not committed)
REPORT.md                         write-up
```

## How to run
1. Download the 2024 and 2025 **Sample Adult CSV** files from the NHIS documentation pages (`adult24csv.zip`, `adult25csv.zip`) and unzip `adult24.csv` and `adult25.csv` into `data/raw/`.
2. In R: `install.packages(c("survey", "dplyr", "tidyr", "ggplot2", "knitr", "kableExtra"))`
3. Open `analysis/glp1_mental_health.Rmd` in RStudio and click **Knit**.
4. Check the **NCHS check** table first: every difference should be 0.

## Status
- [x] Research question and analysis plan
- [x] NHIS 2024 and 2025 variables confirmed
- [x] Data preparation and survey design
- [x] Weighted descriptive tables (Tables 1-2)
- [x] Main models and sensitivity analyses (Tables 3-4, eTable 1)
- [x] Reproduction and correction of the team's 2024 results
- [ ] Team decisions: diabetes only vs prediabetes or diabetes; insurance and income in the main model
- [ ] Manuscript draft
