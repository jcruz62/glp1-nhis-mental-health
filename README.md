<div align="center">

# GLP-1 Use and Mental Health Among U.S. Adults with Diabetes

**Who uses GLP-1 medications, and are depression and anxiety part of the story?**

![R](https://img.shields.io/badge/R-survey%20package-276DC3?logo=r&logoColor=white)
![Data](https://img.shields.io/badge/data-NHIS%202024--2025-2E7D32)
![Design](https://img.shields.io/badge/design-cross--sectional-6A1B9A)
![Validated](https://img.shields.io/badge/validated-matches%20NCHS%20exactly-success)
![Status](https://img.shields.io/badge/status-analysis%20complete-blue)

**Jade Cruz** · UC San Diego, Biostatistics MS
Student analyst with Dennis R. Trinidad, PhD, MPH · UCSD Herbert Wertheim School of Public Health

[Full write-up](REPORT.md) · [All tables](results/tables.md) · [Analysis code](analysis/glp1_mental_health.Rmd) · [Validation](docs/validation.md) · [Work log](docs/work_log.md)

</div>

---

## At a glance

| 👥 Sample | 💉 GLP-1 use, 2024 | 💉 GLP-1 use, 2025 | 🧠 Depression link after adjustment |
|:---:|:---:|:---:|:---:|
| **6,397** U.S. adults with diabetes | **26.5%** | **29.9%** | **OR 1.12** (95% CI 0.95-1.31), not significant |

## Key findings

1. **GLP-1 use is rising.** Among U.S. adults with diagnosed diabetes, use rose from 26.5% to 29.9% in one year, roughly 7 to 8 million adults ([approximate](results/overall_prevalence.md)).
2. **Weight and age drive who uses them.** Use is highest with obesity (38% in 2025) and at ages 50-64, and lowest among non-Hispanic Asian adults (11%) and adults 65 and older (21%).
3. **Depression is linked to use, but not after adjustment.** Adults ever told they had depression use GLP-1s more (36% vs 28% in 2025), but that gap is mostly explained by age, BMI and other traits. Anxiety and the 2025 PHQ-8 and GAD-7 symptom screens show no clear link.
4. **Group differences hold up.** Adding depression and anxiety to the model leaves every sociodemographic difference essentially unchanged (eg, obesity OR 2.39 vs 2.37).

> Cross-sectional data: these are associations, not causal effects.

## Figures

**GLP-1 use rose most among women and non-Hispanic White adults, and stayed flat for adults 65 and older.**

![Figure 1. Weighted GLP-1 use by group, 2024 vs 2025](figures/fig1_glp1_use_by_group.png)

<details>
<summary><b>Figure 2.</b> Mental health and GLP-1 use: the association shrinks after adjustment</summary>

<br>

![Figure 2. Unadjusted and adjusted odds ratios](figures/fig2_mental_health_odds_ratios.png)

Gray = unadjusted, blue = adjusted. Lines crossing the dashed line at 1 mean no clear difference.

</details>

<details>
<summary><b>Figure 3.</b> Sociodemographic differences are unchanged after adding depression and anxiety</summary>

<br>

![Figure 3. Model 1 vs Model 2 odds ratios](figures/fig3_model1_vs_model2.png)

Gray = Model 1 (sociodemographics and BMI), blue = Model 2 (+ depression and anxiety). The pairs line up in every row.

</details>

## Work completed

| Area | What was done | Where |
|---|---|---|
| Audit of the team's 2024 work | Found unweighted estimates, a mislabeled population, swapped depression/anxiety labels, a BMI coding issue, CI typos and unflagged small cells | [docs/team_2024_audit.md](docs/team_2024_audit.md) |
| Reproduction | Rebuilt the team's 2024 SPSS table and models exactly, then corrected them step by step | Tables R1-R3 in [results/tables.md](results/tables.md) |
| 2025 extension | Dr. Trinidad's Table and Logistic Regression for 2025, plus 2024 and pooled | Tables 2-3 |
| Improvements | Survey design throughout, new 2025 PHQ-8/GAD-7 measures, Table 1 by GLP-1 use, Model 1 vs Model 2 comparison, prevalence ratios, sensitivity analyses | Tables 1, 4, eTable 1; Figures 1-3 |
| Validation | Exact match to NCHS Data Brief 537; independent Python cross-check of every main table | [docs/validation.md](docs/validation.md), [validation/](validation/) |
| Decisions | Every analytic choice with its reason, a shared model spec for the team, open questions | [docs/analysis_decisions.md](docs/analysis_decisions.md) |
| Earlier version | First full analysis presented Oct 30, kept for the record | [analysis/archive/](analysis/archive/v1_2026-10-30/) |

Full timeline, including work in progress: [docs/work_log.md](docs/work_log.md)

## Research question

Among U.S. adults with diagnosed diabetes:
- Who uses GLP-1 medications?
- Are depression and anxiety associated with GLP-1 use after accounting for sociodemographic factors and BMI?
- Do sociodemographic differences in use hold up after accounting for mental health?

## Data

**National Health Interview Survey (NHIS), 2024 and 2025 Sample Adult files**, a nationally representative household survey run by NCHS.

| Measure | NHIS item |
|---|---|
| GLP-1 use | "Other than insulin, are you taking any injectable medications to lower your blood sugar or lose weight?" (asked only of adults with prediabetes or diabetes) |
| Depression, anxiety | Ever told by a health professional (2024 and 2025) |
| Current symptoms | PHQ-8 and GAD-7 score ≥10 (2025 only) |

Full variable list and coding: [docs/variable_map.md](docs/variable_map.md)

<details>
<summary><b>Methods</b></summary>

<br>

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

</details>

<details>
<summary><b>Validation</b></summary>

<br>

- Weighted 2024 estimates **match NCHS Data Brief 537 exactly** (eg, 26.5% overall, 33.3% at ages 50-64).
- Key estimates were **recomputed independently** and matched.
- The team's earlier **unweighted 2024 SPSS results were reproduced** within 0.01, then corrected step by step. Adding the survey design widened the CIs; the depression and anxiety labels in the earlier diabetes table had been swapped.

Details: [docs/validation.md](docs/validation.md)

</details>

## Repository layout

```
analysis/
  glp1_mental_health.Rmd          current analysis: data prep, tables, figures (knits to HTML)
  archive/v1_2026-10-30/          first version (Oct 30), superseded
results/
  tables.md                       every table (Check, R1-R3, Tables 1-4, eTable 1)
  glp1_mental_health.html         knitted report (download to view)
  overall_prevalence.md           supplementary prevalence estimates (approximate)
figures/                          Figures 1-3
validation/                       independent Python checks (cross-check, team reproduction, audit)
docs/
  variable_map.md                 NHIS variables, years and coding
  validation.md                   summary of all checks
  team_2024_audit.md              review of the team's original 2024 output
  analysis_decisions.md           decisions, shared model spec, open questions
  work_log.md                     timeline of the work
data/raw/                         NHIS CSV files (not committed)
REPORT.md                         full write-up
```

## How to run

1. Download the 2024 and 2025 **Sample Adult CSV** files from the NHIS documentation pages (`adult24csv.zip`, `adult25csv.zip`) and unzip `adult24.csv` and `adult25.csv` into `data/raw/`.
2. In R:
   ```r
   install.packages(c("survey", "dplyr", "tidyr", "ggplot2", "knitr", "kableExtra"))
   ```
3. Open `analysis/glp1_mental_health.Rmd` in RStudio and click **Knit**.
4. Check the **NCHS check** table first: every difference should be 0.

## Status

- [x] Research question and analysis plan
- [x] NHIS 2024 and 2025 variables confirmed
- [x] Data preparation and survey design
- [x] Weighted descriptive tables (Tables 1-2)
- [x] Main models and sensitivity analyses (Tables 3-4, eTable 1)
- [x] Reproduction and correction of the team's 2024 results
- [x] Independent validation (NCHS check and Python cross-check)
- [ ] Team decisions: diabetes only vs prediabetes or diabetes; insurance and income in the main model
- [ ] Code cleanup: name every function argument
- [ ] Manuscript draft
