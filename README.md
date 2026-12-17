# GLP-1 Medication Use and Mental Health Among U.S. Adults with Prediabetes or Diabetes

**National Health Interview Survey, 2024-2025**

Jade Cruz, UC San Diego (Biostatistics MS)
Student analyst with Dennis R. Trinidad, PhD, MPH, UC San Diego Herbert Wertheim School of Public Health

> **Update, December 2026.** Per Dr. Trinidad, the analytic population is now adults with **prediabetes or diagnosed diabetes**, everyone NHIS asked the GLP-1 question. The main model is **Model 3** (depression and anxiety together, controlling for survey year), and **Model 4** adds diabetes vs prediabetes. The earlier diabetes-only results are kept as a sensitivity analysis (eTable 1).

---

## Summary

**Objective.** To identify sociodemographic and clinical factors associated with GLP-1 medication use among U.S. adults with prediabetes or diagnosed diabetes, to determine whether depression and anxiety are associated with use after adjustment for these factors, including body mass index (BMI), and to assess whether sociodemographic differences in use persist after accounting for mental health.

**Design.** Cross-sectional analysis of the 2024 and 2025 National Health Interview Survey (NHIS) Sample Adult files, using survey weights, strata, and primary sampling units throughout.

**Participants.** 12,910 adults with prediabetes or diagnosed diabetes who answered the GLP-1 question (2024, n = 7,317; 2025, n = 5,593), of whom 6,397 had diagnosed diabetes.

**Results.** Weighted GLP-1 use was 17.6% (95% CI, 16.8-18.5) across both years, rising from 16.3% (95% CI, 15.1-17.4) in 2024 to 18.9% (95% CI, 17.7-20.2) in 2025. Use was far higher with diagnosed diabetes than prediabetes (26.5% vs 6.1% in 2024; 29.9% vs 8.9% in 2025), and higher with obesity and at ages 50-64 years. In the main model (Model 3), lifetime depression was associated with modestly higher odds of use (OR, 1.22; 95% CI, 1.05-1.43) and anxiety was not (OR, 0.93; 95% CI, 0.79-1.10). The depression association held after adding diabetes status (Model 4 OR, 1.20; 95% CI, 1.02-1.41). Sociodemographic differences in use were essentially unchanged after adding depression and anxiety.

**Conclusion.** Differences in who uses GLP-1 medications mainly reflect diabetes status, BMI, age, and sociodemographic factors. A history of depression is associated with somewhat higher use, while anxiety is not. Because the data are cross-sectional, these findings are associations, not causal effects.

---

## Results

### 1. GLP-1 use by population group

**Table 1.** Weighted prevalence of GLP-1 use among U.S. adults with prediabetes or diabetes, 2024 and 2025 (report Table 2)

| Characteristic | 2024, % (95% CI) | 2025, % (95% CI) |
|:---|:---:|:---:|
| **Overall** | **16.3 (15.1-17.4)** | **18.9 (17.7-20.2)** |
| *Diabetes status* | | |
| Prediabetes | 6.1 (5.2-7.2) | 8.9 (7.7-10.3) |
| Diagnosed diabetes | 26.5 (24.7-28.5) | 29.9 (27.7-32.1) |
| *Age, y* | | |
| 18-49 | 14.3 (12.1-16.7) | 20.2 (17.5-23.0) |
| 50-64 | 21.4 (19.4-23.6) | 23.7 (21.4-26.1) |
| 65 or older | 13.3 (11.9-14.9) | 14.3 (12.8-15.8) |
| *Sex* | | |
| Male | 15.8 (14.2-17.6) | 16.7 (15.1-18.4) |
| Female | 16.6 (15.2-18.2) | 20.9 (19.1-22.8) |
| *Race and ethnicity* | | |
| Non-Hispanic White | 16.1 (14.9-17.5) | 21.4 (19.8-23.0) |
| Hispanic | 19.8 (16.4-23.6) | 17.8 (14.6-21.4) |
| Non-Hispanic Black | 14.9 (12.2-18.0) | 16.7 (13.7-20.1) |
| Non-Hispanic Asian | 8.2 (5.5-11.6) | 7.5 (4.6-11.4) |
| Non-Hispanic other or multiple | 21.5 (15.3-28.8) | 22.9 (15.1-32.5) |
| *BMI category* | | |
| Underweight or healthy weight | 9.0 (7.1-11.3) | 9.3 (7.2-11.8) |
| Overweight | 13.9 (12.0-15.9) | 16.9 (14.9-19.2) |
| Obesity | 20.0 (18.4-21.7) | 23.6 (21.9-25.5) |
| *Ever told depression* | | |
| Yes | 19.6 (17.3-22.1) | 23.3 (20.7-26.0) |
| No | 15.2 (13.9-16.5) | 17.5 (16.1-19.0) |

Weighted percentages with Korn-Graubard 95% CIs. Full table with education, urbanicity, insurance, income, and anxiety: [results/tables.md](results/tables.md). PHQ-8 and GAD-7 are excluded from the descriptive tables because they were collected in 2025 only.

![Figure 1](figures/fig1_glp1_use_by_group.png)

**Figure 1.** Weighted prevalence of GLP-1 use by group, 2024 (gray) and 2025 (blue). Points are weighted percentages; bars are 95% CIs. Use is three to four times higher with diagnosed diabetes than with prediabetes, and rose most among women, non-Hispanic White adults, and adults aged 18-49 years.

### 2. Association of mental health with GLP-1 use

**Table 2.** Odds ratios for GLP-1 use by mental health measure, adults with prediabetes or diabetes (report Table 3)

| Measure | Data | n | Unadjusted OR (95% CI) | Adjusted OR (95% CI) |
|:---|:---:|---:|:---:|:---:|
| Ever told depression | 2024 | 7,124 | 1.35 (1.13-1.61) | 1.27 (1.05-1.52) |
| Ever told anxiety | 2024 | 7,118 | 1.23 (1.02-1.49) | 1.17 (0.96-1.42) |
| Ever told depression | 2025 | 5,465 | 1.41 (1.18-1.69) | 1.11 (0.92-1.34) |
| Ever told anxiety | 2025 | 5,466 | 1.23 (1.01-1.50) | 0.96 (0.78-1.19) |
| PHQ-8 score of 10 or higher | 2025 | 5,350 | 1.13 (0.87-1.47) | 0.93 (0.71-1.21) |
| GAD-7 score of 10 or higher | 2025 | 5,345 | 1.00 (0.74-1.36) | 0.82 (0.60-1.13) |
| **Ever told depression** | **2024-2025** | **12,589** | **1.38 (1.21-1.56)** | **1.18 (1.03-1.35)** |
| **Ever told anxiety** | **2024-2025** | **12,584** | **1.23 (1.07-1.42)** | **1.05 (0.91-1.21)** |

Survey-weighted logistic regression; each row is a separate model. Adjusted models include age, sex, race and ethnicity, education, BMI category, and urbanicity (plus survey year when pooled). Unadjusted and adjusted models use the same respondents.

![Figure 2](figures/fig2_mental_health_odds_ratios.png)

**Figure 2.** Unadjusted (gray) and adjusted (blue) odds ratios for GLP-1 use. Bars are 95% CIs on a log scale; the dashed line marks no association. Adjustment lowers every estimate. After adjustment, only depression (2024 and pooled) has a CI entirely above 1.

### 3. Adjusted models with depression, anxiety, or both (Models 1-4)

Four adjusted models, each including age, sex, race and ethnicity, education, BMI category, and urbanicity. **Model 1** adds lifetime depression, **Model 2** adds lifetime anxiety, **Model 3** adds both (the main model), and **Model 4** adds diabetes vs prediabetes to Model 3. The combined 2024-2025 models also control for survey year. All four models in a table use the same respondents.

**Table 3.** Adjusted odds ratios for GLP-1 use, combined 2024-2025, n = 12,575 (report Table 4)

| Characteristic (reference) | Model 1 OR (95% CI) | Model 2 OR (95% CI) | Model 3 OR (95% CI) | Model 4 OR (95% CI) |
|:---|:---:|:---:|:---:|:---:|
| Ever told depression (no) | 1.18 (1.03-1.35) | Not included | 1.22 (1.05-1.43) | 1.20 (1.02-1.41) |
| Ever told anxiety (no) | Not included | 1.05 (0.91-1.22) | 0.93 (0.79-1.10) | 0.95 (0.79-1.14) |
| Age 50-64 y (18-49 y) | 1.46 (1.25-1.71) | 1.45 (1.24-1.70) | 1.45 (1.24-1.70) | 1.19 (1.01-1.41) |
| Age 65 y or older (18-49 y) | 0.87 (0.74-1.03) | 0.86 (0.73-1.02) | 0.87 (0.73-1.03) | 0.61 (0.51-0.72) |
| Female (male) | 1.19 (1.05-1.34) | 1.20 (1.06-1.36) | 1.19 (1.05-1.34) | 1.35 (1.19-1.53) |
| Hispanic (non-Hispanic White) | 1.03 (0.86-1.24) | 1.02 (0.85-1.23) | 1.03 (0.85-1.24) | 1.00 (0.83-1.21) |
| Non-Hispanic Black (non-Hispanic White) | 0.80 (0.66-0.96) | 0.78 (0.65-0.94) | 0.79 (0.66-0.96) | 0.75 (0.62-0.91) |
| Non-Hispanic Asian (non-Hispanic White) | 0.45 (0.33-0.63) | 0.44 (0.32-0.61) | 0.45 (0.33-0.63) | 0.43 (0.31-0.61) |
| Non-Hispanic other or multiple (non-Hispanic White) | 1.14 (0.83-1.58) | 1.14 (0.83-1.57) | 1.14 (0.83-1.58) | 1.14 (0.79-1.64) |
| Some college (high school or less) | 1.14 (1.00-1.31) | 1.14 (1.00-1.31) | 1.14 (1.00-1.31) | 1.26 (1.10-1.46) |
| Bachelor's degree or higher (high school or less) | 1.22 (1.06-1.42) | 1.22 (1.05-1.41) | 1.22 (1.05-1.42) | 1.51 (1.29-1.76) |
| Overweight (underweight or healthy weight) | 1.76 (1.43-2.17) | 1.76 (1.43-2.16) | 1.77 (1.43-2.17) | 1.78 (1.44-2.21) |
| Obesity (underweight or healthy weight) | 2.47 (2.03-3.00) | 2.48 (2.04-3.01) | 2.47 (2.03-3.00) | 2.50 (2.05-3.04) |
| Nonmetropolitan (metropolitan) | 1.16 (1.01-1.34) | 1.17 (1.02-1.34) | 1.16 (1.01-1.34) | 1.04 (0.90-1.20) |
| Diagnosed diabetes (prediabetes) | Not included | Not included | Not included | 5.56 (4.83-6.41) |

In Models 3 and 4, depression and anxiety are mutually adjusted. Sociodemographic odds ratios are nearly identical across Models 1-3. Adding diabetes status (Model 4) shifts the age, sex, and education estimates, because those groups differ in how many have diagnosed diabetes, but leaves the depression and anxiety estimates almost unchanged.

![Figure 3](figures/fig3_models_1_to_4.png)

**Figure 3.** Adjusted odds ratios from Models 1-4, combined 2024-2025. Models 1-3 overlap for every sociodemographic group, so mental health does not explain sociodemographic differences in GLP-1 use. Model 4 (red) shows that diagnosed diabetes is by far the strongest factor (OR, 5.56).

**Table 4.** Key adjusted odds ratios by survey year (report Tables 5 and 6)

| Characteristic (reference) | 2024 Model 3 | 2024 Model 4 | 2025 Model 3 | 2025 Model 4 |
|:---|:---:|:---:|:---:|:---:|
| Ever told depression (no) | 1.24 (1.00-1.54) | 1.24 (0.98-1.56) | 1.20 (0.97-1.49) | 1.16 (0.93-1.45) |
| Ever told anxiety (no) | 1.03 (0.81-1.29) | 1.09 (0.84-1.41) | 0.87 (0.68-1.10) | 0.85 (0.66-1.09) |
| Female (male) | 1.00 (0.84-1.19) | 1.13 (0.95-1.34) | 1.38 (1.16-1.63) | 1.58 (1.32-1.90) |
| Hispanic (non-Hispanic White) | 1.46 (1.14-1.87) | 1.42 (1.10-1.83) | 0.75 (0.58-0.98) | 0.73 (0.56-0.95) |
| Non-Hispanic Black (non-Hispanic White) | 0.99 (0.76-1.28) | 0.97 (0.74-1.27) | 0.66 (0.51-0.86) | 0.59 (0.45-0.78) |
| Non-Hispanic Asian (non-Hispanic White) | 0.63 (0.41-0.97) | 0.61 (0.39-0.96) | 0.34 (0.21-0.56) | 0.32 (0.19-0.53) |
| Obesity (underweight or healthy weight) | 2.31 (1.77-3.03) | 2.32 (1.78-3.03) | 2.69 (2.02-3.57) | 2.76 (2.07-3.69) |
| Diagnosed diabetes (prediabetes) | Not included | 6.33 (5.20-7.71) | Not included | 5.13 (4.18-6.29) |

Values are OR (95% CI); 2024, n = 7,113; 2025, n = 5,462. Each year uses its annual survey weights. Models 1 and 2 and all covariates: [results/tables.md](results/tables.md). The sex and race differences seen in the combined data come mainly from 2025: in 2024, women and men did not differ and Hispanic adults had higher odds of use, while in 2025 women had higher odds and Hispanic, non-Hispanic Black, and non-Hispanic Asian adults had lower odds than non-Hispanic White adults. In Model 3 the depression estimate is similar in both years (1.24 and 1.20), but each single-year CI reaches 1; it is clearer in the larger pooled sample.

### 4. Sensitivity analyses

**Table 5.** Adjusted association of depression and anxiety with GLP-1 use under alternative specifications, pooled 2024-2025 (report eTable 1)

| Specification | Depression (95% CI) | Anxiety (95% CI) |
|:---|:---:|:---:|
| Primary adjusted model (one measure per model), OR | 1.18 (1.03-1.35) | 1.05 (0.91-1.21) |
| Adding insurance and family income, OR | 1.23 (1.07-1.41) | 1.08 (0.93-1.25) |
| Adding current insulin and diabetes pills, OR | 1.16 (1.00-1.33) | 1.06 (0.91-1.24) |
| Prevalence ratio | 1.14 (1.03-1.26) | 1.04 (0.93-1.16) |
| Women only, OR | 1.20 (1.01-1.43) | 1.08 (0.90-1.30) |
| Men only, OR | 1.13 (0.92-1.40) | 0.99 (0.78-1.26) |
| Interaction with sex, P value | .49 | .33 |
| Unweighted model, OR | 1.23 (1.11-1.37) | 1.14 (1.02-1.28) |
| Adding diabetes vs prediabetes, OR | 1.17 (1.01-1.34) | 1.06 (0.91-1.24) |
| Diagnosed diabetes only (earlier main population), OR | 1.12 (0.95-1.31) | 0.95 (0.80-1.14) |

Each row fits one mental health measure at a time (Table 2 style), not Model 3. The depression estimate is modest (OR about 1.1-1.2) and consistent across specifications, but its CI includes 1 when the population is restricted to adults with diagnosed diabetes. The anxiety estimate is near 1 throughout, except in the unweighted model, which ignores the survey design.

---

## Data and Methods

| Component | Specification |
|:---|:---|
| Data source | NHIS 2024 and 2025 Sample Adult public-use files (National Center for Health Statistics) |
| Population | Adults aged 18 years or older with prediabetes or diagnosed diabetes who answered the GLP-1 question (everyone NHIS asked); diagnosed diabetes only as a sensitivity analysis |
| Outcome | GLP-1 use: "Other than insulin, are you taking any injectable medications to lower your blood sugar or lose weight?" Asked only of adults with prediabetes or diabetes |
| Mental health measures | Ever told depression and ever told anxiety (both years); PHQ-8 and GAD-7 scores of 10 or higher (2025 only) |
| Covariates | Age, sex, race and ethnicity, education, BMI category (NCHS `BMICAT_A`), urbanicity; survey year when pooled; diabetes vs prediabetes in Model 4 |
| Prevalence | Weighted percentages with Korn-Graubard 95% CIs |
| Models | Survey-weighted logistic regression (`survey::svyglm`, quasibinomial); subgroups analyzed as domains of the full design |
| Pooling | Years stacked with weights divided by 2 |
| Missing data | Complete-case analysis (under 2% missing for every covariate) |
| Reporting | STROBE guidelines for cross-sectional studies |

Variable names and coding: [docs/variable_map.md](docs/variable_map.md). Analytic decisions and rationale: [docs/analysis_decisions.md](docs/analysis_decisions.md).

### Validation

Weighted 2024 estimates among adults with diagnosed diabetes (the population NCHS published) were compared with NCHS Data Brief 537 before any results were interpreted.

| Group | NCHS published, % | This analysis, % |
|:---|:---:|:---:|
| Overall | 26.5 | 26.5 |
| Men | 25.9 | 25.9 |
| Women | 27.2 | 27.2 |
| Age 50-64 y | 33.3 | 33.3 |
| Age 65 y or older | 20.8 | 20.8 |
| Non-Hispanic Asian | 12.1 | 12.1 |
| Obesity | 32.4 | 32.4 |

All main tables (Tables 1-6 and the eTable 1 prevalence ratio) were also recomputed independently in Python for the current population ([validation/](validation/)), and every point estimate and sample size matched; and the team's earlier unweighted 2024 SPSS results were reproduced and corrected step by step. Details: [docs/validation.md](docs/validation.md) and [docs/team_2024_audit.md](docs/team_2024_audit.md).

### Limitations

- Cross-sectional design: the temporal order of GLP-1 use and mental health conditions is unknown.
- The GLP-1 item covers any non-insulin injectable for blood sugar or weight and does not capture oral semaglutide.
- Only adults with prediabetes or diabetes were asked about GLP-1 use, so use for weight loss alone is not captured. Prediabetes and diabetes are combined; Model 4 adjusts for which one a person has.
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
| December 2026 update | Main population broadened to prediabetes or diabetes; Model 4 (adds diabetes status); diabetes-only results moved to sensitivity analyses | Tables 1-5, Figures 1-3 |
| Analytic improvements | Survey design throughout; 2025 PHQ-8 and GAD-7; characteristics by GLP-1 use; adjusted Models 1-4 (combined and by year); prevalence ratios; sensitivity analyses | Tables 3-5, Figures 1-3 |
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
figures/                          Figures 1-3 (Figure 3 = Models 1-4)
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
- [x] Primary population: prediabetes or diabetes (Dr. Trinidad, Dec 2026)
- [x] Model 4 adding diabetes status
- [ ] Team decision on insurance and income in the main model
- [ ] Code refinement (explicitly named function arguments)
- [ ] Manuscript or abstract (waiting on Dr. Trinidad)

## Data Source

National Center for Health Statistics. National Health Interview Survey, 2024 and 2025. Public-use data files and documentation. Hyattsville, MD: NCHS.
