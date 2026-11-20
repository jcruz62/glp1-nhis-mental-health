# GLP-1 Medication Use and Mental Health Among U.S. Adults with Diabetes

**National Health Interview Survey, 2024-2025**

Jade Cruz, UC San Diego (Biostatistics MS)
Student analyst with Dennis R. Trinidad, PhD, MPH, UC San Diego Herbert Wertheim School of Public Health

---

## Summary

**Objective.** To identify sociodemographic and clinical factors associated with GLP-1 medication use among U.S. adults with diagnosed diabetes, to determine whether depression and anxiety are associated with use after adjustment for these factors, including body mass index (BMI), and to assess whether sociodemographic differences in use persist after accounting for mental health.

**Design.** Cross-sectional analysis of the 2024 and 2025 National Health Interview Survey (NHIS) Sample Adult files, using survey weights, strata, and primary sampling units throughout.

**Participants.** 6,397 adults with diagnosed diabetes who answered the GLP-1 question (2024, n = 3,702; 2025, n = 2,695).

**Results.** Weighted GLP-1 use rose from 26.5% (95% CI, 24.7-28.5) in 2024 to 29.9% (95% CI, 27.7-32.1) in 2025. Use was highest among adults with obesity and those aged 50-64 years, and lowest among non-Hispanic Asian adults and adults aged 65 years or older. Lifetime depression was associated with higher crude odds of use (pooled OR, 1.40; 95% CI, 1.20-1.64) but not after adjustment (OR, 1.12; 95% CI, 0.95-1.31). Anxiety and current symptoms (PHQ-8 and GAD-7 scores of 10 or higher) showed no clear association. Sociodemographic differences in use were unchanged after adding depression and anxiety to the model.

**Conclusion.** Differences in who uses GLP-1 medications reflect age, body mass index, and sociodemographic factors rather than mental health history. Because the data are cross-sectional, these findings are associations, not causal effects.

---

## Results

### 1. GLP-1 use by population group

**Table 1.** Weighted prevalence of GLP-1 use among U.S. adults with diagnosed diabetes, 2024 and 2025 (report Table 2)

| Characteristic | 2024, % (95% CI) | 2025, % (95% CI) |
|:---|:---:|:---:|
| **Overall** | **26.5 (24.7-28.5)** | **29.9 (27.7-32.1)** |
| *Age, y* | | |
| 18-49 | 28.9 (23.9-34.2) | 36.3 (30.6-42.4) |
| 50-64 | 33.3 (29.9-36.9) | 38.4 (34.5-42.5) |
| 65 or older | 20.8 (18.5-23.4) | 20.8 (18.6-23.2) |
| *Sex* | | |
| Male | 25.9 (23.1-28.8) | 26.3 (23.6-29.2) |
| Female | 27.2 (24.8-29.8) | 33.4 (30.2-36.8) |
| *Race and ethnicity* | | |
| Non-Hispanic White | 26.2 (24.0-28.4) | 33.5 (30.8-36.3) |
| Hispanic | 31.3 (25.6-37.5) | 29.9 (23.8-36.5) |
| Non-Hispanic Black | 26.5 (21.4-32.2) | 24.5 (19.6-29.9) |
| Non-Hispanic Asian | 12.1 (7.1-18.8) | 10.9 (6.2-17.4) |
| *BMI category* | | |
| Underweight or healthy weight | 16.3 (12.7-20.6) | 15.8 (12.0-20.3) |
| Overweight | 22.2 (19.1-25.5) | 24.7 (21.2-28.6) |
| Obesity | 32.4 (29.7-35.1) | 37.9 (34.9-41.0) |
| *Ever told depression* | | |
| Yes | 31.6 (27.8-35.5) | 36.1 (31.6-40.7) |
| No | 25.1 (22.9-27.3) | 27.8 (25.3-30.4) |

Weighted percentages with Korn-Graubard 95% CIs. Full table with education, urbanicity, insurance, income, and anxiety: [results/tables.md](results/tables.md). PHQ-8 and GAD-7 are excluded from the descriptive tables because they were collected in 2025 only.

![Figure 1](figures/fig1_glp1_use_by_group.png)

**Figure 1.** Weighted prevalence of GLP-1 use by group, 2024 (gray) and 2025 (blue). Points are weighted percentages; bars are 95% CIs. Use increased among women and non-Hispanic White adults and was unchanged among adults aged 65 years or older.

### 2. Association of mental health with GLP-1 use

**Table 2.** Odds ratios for GLP-1 use by mental health measure, adults with diagnosed diabetes (report Table 3)

| Measure | Data | n | Unadjusted OR (95% CI) | Adjusted OR (95% CI) |
|:---|:---:|---:|:---:|:---:|
| Ever told depression | 2024 | 3,598 | 1.35 (1.09-1.67) | 1.23 (0.99-1.52) |
| Ever told anxiety | 2024 | 3,594 | 1.29 (1.03-1.63) | 1.16 (0.92-1.46) |
| Ever told depression | 2025 | 2,625 | 1.44 (1.14-1.81) | 0.98 (0.77-1.25) |
| Ever told anxiety | 2025 | 2,624 | 1.16 (0.91-1.49) | 0.77 (0.59-1.00) |
| PHQ-8 score of 10 or higher | 2025 | 2,570 | 1.16 (0.85-1.60) | 0.92 (0.65-1.28) |
| GAD-7 score of 10 or higher | 2025 | 2,565 | 1.08 (0.74-1.57) | 0.81 (0.54-1.20) |
| **Ever told depression** | **2024-2025** | **6,223** | **1.40 (1.20-1.64)** | **1.12 (0.95-1.31)** |
| **Ever told anxiety** | **2024-2025** | **6,218** | **1.23 (1.04-1.45)** | **0.95 (0.80-1.14)** |

Survey-weighted logistic regression; each row is a separate model. Adjusted models include age, sex, race and ethnicity, education, BMI category, and urbanicity (plus survey year when pooled). Unadjusted and adjusted models use the same respondents.

![Figure 2](figures/fig2_mental_health_odds_ratios.png)

**Figure 2.** Unadjusted (gray) and adjusted (blue) odds ratios for GLP-1 use. Bars are 95% CIs on a log scale; the dashed line marks no association. After adjustment, every interval includes 1.

### 3. Adjusted models with depression, anxiety, or both

Three adjusted models, each including age, sex, race and ethnicity, education, BMI category, and urbanicity. **Model 1** adds lifetime depression, **Model 2** adds lifetime anxiety, and **Model 3** adds both. The combined 2024-2025 models also control for survey year. All three models in a table use the same respondents.

**Table 3.** Adjusted odds ratios for GLP-1 use, combined 2024-2025, n = 6,214 (report Table 4)

| Characteristic (reference) | Model 1 OR (95% CI) | Model 2 OR (95% CI) | Model 3 OR (95% CI) |
|:---|:---:|:---:|:---:|
| Ever told depression (no) | 1.12 (0.95-1.31) | Not included | 1.23 (1.02-1.48) |
| Ever told anxiety (no) | Not included | 0.95 (0.80-1.14) | 0.84 (0.68-1.04) |
| Age 50-64 y (18-49 y) | 1.23 (0.99-1.52) | 1.23 (0.99-1.52) | 1.22 (0.98-1.51) |
| Age 65 y or older (18-49 y) | 0.63 (0.51-0.77) | 0.62 (0.50-0.76) | 0.61 (0.50-0.76) |
| Female (male) | 1.27 (1.09-1.47) | 1.29 (1.11-1.49) | 1.27 (1.10-1.48) |
| Hispanic (non-Hispanic White) | 1.08 (0.86-1.35) | 1.06 (0.85-1.33) | 1.07 (0.85-1.34) |
| Non-Hispanic Black (non-Hispanic White) | 0.76 (0.61-0.95) | 0.74 (0.59-0.93) | 0.75 (0.60-0.94) |
| Non-Hispanic Asian (non-Hispanic White) | 0.38 (0.26-0.57) | 0.37 (0.25-0.56) | 0.38 (0.25-0.57) |
| Non-Hispanic other or multiple (non-Hispanic White) | 1.06 (0.69-1.61) | 1.05 (0.69-1.61) | 1.05 (0.69-1.60) |
| Some college (high school or less) | 1.37 (1.16-1.63) | 1.38 (1.16-1.63) | 1.38 (1.16-1.63) |
| Bachelor's degree or higher (high school or less) | 1.38 (1.16-1.65) | 1.37 (1.15-1.64) | 1.38 (1.15-1.65) |
| Overweight (underweight or healthy weight) | 1.51 (1.20-1.91) | 1.51 (1.20-1.92) | 1.52 (1.20-1.92) |
| Obesity (underweight or healthy weight) | 2.37 (1.90-2.95) | 2.39 (1.92-2.98) | 2.37 (1.90-2.96) |
| Nonmetropolitan (metropolitan) | 1.09 (0.92-1.29) | 1.09 (0.92-1.30) | 1.09 (0.92-1.30) |

In Model 3, depression and anxiety are mutually adjusted. Sociodemographic odds ratios are nearly identical across the three models.

![Figure 3](figures/fig3_models_1_to_3.png)

**Figure 3.** Adjusted odds ratios from Model 1 (depression), Model 2 (anxiety), and Model 3 (both), combined 2024-2025. Estimates for every sociodemographic group overlap across models, indicating that mental health does not explain sociodemographic differences in GLP-1 use.

**Table 4.** Key adjusted odds ratios by survey year (report Tables 5 and 6)

| Characteristic (reference) | 2024 Model 1 | 2024 Model 2 | 2024 Model 3 | 2025 Model 1 | 2025 Model 2 | 2025 Model 3 |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|
| Ever told depression (no) | 1.22 (0.99-1.51) | | 1.20 (0.92-1.56) | 0.98 (0.77-1.25) | | 1.21 (0.92-1.58) |
| Ever told anxiety (no) | | 1.16 (0.92-1.46) | 1.03 (0.77-1.38) | | 0.77 (0.59-1.01) | 0.69 (0.51-0.93) |
| Female (male) | 1.01 (0.83-1.23) | 1.02 (0.83-1.24) | 1.01 (0.83-1.23) | 1.63 (1.31-2.01) | 1.67 (1.35-2.07) | 1.65 (1.33-2.04) |
| Non-Hispanic Black (non-Hispanic White) | 1.09 (0.80-1.48) | 1.08 (0.79-1.46) | 1.09 (0.80-1.48) | 0.52 (0.38-0.72) | 0.51 (0.37-0.70) | 0.51 (0.37-0.71) |
| Non-Hispanic Asian (non-Hispanic White) | 0.54 (0.31-0.95) | 0.54 (0.31-0.94) | 0.54 (0.31-0.95) | 0.27 (0.15-0.48) | 0.25 (0.14-0.45) | 0.25 (0.14-0.46) |
| Obesity (underweight or healthy weight) | 2.10 (1.55-2.86) | 2.11 (1.56-2.87) | 2.10 (1.55-2.86) | 2.82 (2.04-3.89) | 2.85 (2.06-3.95) | 2.82 (2.04-3.91) |

Values are OR (95% CI); 2024, n = 3,591; 2025, n = 2,623. Each year uses its annual survey weights. Full tables with all covariates: [results/tables.md](results/tables.md). The sex and race differences seen in the combined data come mainly from 2025. In 2025 only, anxiety was associated with lower odds of use when mutually adjusted for depression (Model 3); this was not seen in 2024 or in the combined data.

### 4. Sensitivity analyses

**Table 4.** Adjusted association of depression and anxiety with GLP-1 use under alternative specifications, pooled 2024-2025 (report eTable 1)

| Specification | Depression (95% CI) | Anxiety (95% CI) |
|:---|:---:|:---:|
| Primary adjusted model, OR | 1.12 (0.95-1.31) | 0.95 (0.80-1.14) |
| Adding insurance and family income, OR | 1.21 (1.03-1.42) | 1.01 (0.84-1.21) |
| Adding current insulin and diabetes pills, OR | 1.11 (0.94-1.30) | 0.96 (0.80-1.14) |
| Prevalence ratio | 1.07 (0.97-1.19) | 0.97 (0.86-1.09) |
| Women only, OR | 1.18 (0.96-1.46) | 1.01 (0.80-1.26) |
| Men only, OR | 1.03 (0.80-1.32) | 0.87 (0.66-1.15) |
| Interaction with sex, P value | .25 | .26 |
| Unweighted model, OR | 1.17 (1.02-1.33) | 1.08 (0.94-1.24) |
| Prediabetes or diabetes population, OR | 1.17 (1.01-1.34) | 1.06 (0.91-1.24) |

The anxiety estimate is stable across specifications. The depression estimate becomes borderline significant when insurance and income are added and in the broader prediabetes-or-diabetes population.

---

## Data and Methods

| Component | Specification |
|:---|:---|
| Data source | NHIS 2024 and 2025 Sample Adult public-use files (National Center for Health Statistics) |
| Population | Adults aged 18 years or older with diagnosed diabetes who answered the GLP-1 question |
| Outcome | GLP-1 use: "Other than insulin, are you taking any injectable medications to lower your blood sugar or lose weight?" Asked only of adults with prediabetes or diabetes |
| Mental health measures | Ever told depression and ever told anxiety (both years); PHQ-8 and GAD-7 scores of 10 or higher (2025 only) |
| Covariates | Age, sex, race and ethnicity, education, BMI category (NCHS `BMICAT_A`), urbanicity; survey year when pooled |
| Prevalence | Weighted percentages with Korn-Graubard 95% CIs |
| Models | Survey-weighted logistic regression (`survey::svyglm`, quasibinomial); subgroups analyzed as domains of the full design |
| Pooling | Years stacked with weights divided by 2 |
| Missing data | Complete-case analysis (under 2% missing for every covariate) |
| Reporting | STROBE guidelines for cross-sectional studies |

Variable names and coding: [docs/variable_map.md](docs/variable_map.md). Analytic decisions and rationale: [docs/analysis_decisions.md](docs/analysis_decisions.md).

### Validation

Weighted 2024 estimates were compared with NCHS Data Brief 537 before any results were interpreted.

| Group | NCHS published, % | This analysis, % |
|:---|:---:|:---:|
| Overall | 26.5 | 26.5 |
| Men | 25.9 | 25.9 |
| Women | 27.2 | 27.2 |
| Age 50-64 y | 33.3 | 33.3 |
| Age 65 y or older | 20.8 | 20.8 |
| Non-Hispanic Asian | 12.1 | 12.1 |
| Obesity | 32.4 | 32.4 |

All main tables were also recomputed independently in Python ([validation/](validation/)), and the team's earlier unweighted 2024 SPSS results were reproduced and corrected step by step. Details: [docs/validation.md](docs/validation.md) and [docs/team_2024_audit.md](docs/team_2024_audit.md).

### Limitations

- Cross-sectional design: the temporal order of GLP-1 use and mental health conditions is unknown.
- The GLP-1 item covers any non-insulin injectable for blood sugar or weight and does not capture oral semaglutide.
- Only adults with prediabetes or diabetes were asked about GLP-1 use.
- Lifetime diagnoses may predate GLP-1 use; PHQ-8 and GAD-7 are screening tools and were collected in 2025 only.
- Height, weight, diagnoses, and medication use are self-reported.
- Residual confounding by diabetes duration, glycemic control, other medications, and health care use is possible.

---

## Work Completed

| Area | Description | Location |
|:---|:---|:---|
| Audit of prior work | Review of the team's 2024 output: unweighted estimates, mislabeled population, swapped depression and anxiety labels, BMI coding issue, CI errors, unflagged small cells | [docs/team_2024_audit.md](docs/team_2024_audit.md) |
| Reproduction | Rebuilt the team's 2024 SPSS table and models, then corrected them step by step | Tables R1-R3, [results/tables.md](results/tables.md) |
| 2025 extension | Prevalence table and logistic regression for 2025, alongside 2024 and pooled estimates | Tables 1-2 |
| Analytic improvements | Survey design throughout; 2025 PHQ-8 and GAD-7; characteristics by GLP-1 use; adjusted models with depression, anxiety, or both (combined and by year); prevalence ratios; sensitivity analyses | Tables 3-4, Figures 1-3 |
| Validation | Exact match to published NCHS estimates; independent recomputation of all main tables | [docs/validation.md](docs/validation.md) |
| Documentation | Variable map, analytic decisions, shared model specification, open questions | [docs/](docs/) |
| Earlier version | First full analysis (October 30, 2026), retained for the record | [analysis/archive/](analysis/archive/v1_2026-10-30/) |

A dated record of the work, including items in progress, is in [docs/work_log.md](docs/work_log.md).

## Repository Structure

```
analysis/
  glp1_mental_health.Rmd          Current analysis (data preparation, tables, figures)
  archive/v1_2026-10-30/          First version, superseded
results/
  tables.md                       All tables from the report
  glp1_mental_health.html         Knitted report
  overall_prevalence.md           Supplementary prevalence estimates (approximate)
figures/                          Figures 1-3
validation/                       Independent Python checks
docs/
  variable_map.md                 NHIS variables, years, and coding
  validation.md                   Summary of all validation checks
  team_2024_audit.md              Review of the team's 2024 output
  analysis_decisions.md           Decisions, model specification, open questions
  work_log.md                     Project timeline
data/raw/                         NHIS data files (not committed)
REPORT.md                         Full report
```

## Reproducing the Analysis

1. Download the 2024 and 2025 Sample Adult CSV files (`adult24csv.zip`, `adult25csv.zip`) from the NHIS documentation pages and place `adult24.csv` and `adult25.csv` in `data/raw/`.
2. Install the required R packages:
   ```r
   install.packages(c("survey", "dplyr", "tidyr", "ggplot2", "knitr", "kableExtra"))
   ```
3. Open `analysis/glp1_mental_health.Rmd` in RStudio and knit to HTML.
4. Confirm that the NCHS check table shows a difference of 0 for every row before reviewing results.

## Project Status

- [x] Research question and analysis plan
- [x] Variable confirmation for NHIS 2024 and 2025
- [x] Data preparation and survey design
- [x] Weighted descriptive analysis
- [x] Primary models and sensitivity analyses
- [x] Reproduction and correction of prior team results
- [x] Independent validation
- [ ] Team decisions on primary population and covariate set
- [ ] Code refinement (explicitly named function arguments)
- [ ] Manuscript draft

## Data Source

National Center for Health Statistics. National Health Interview Survey, 2024 and 2025. Public-use data files and documentation. Hyattsville, MD: NCHS.
