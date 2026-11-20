# GLP-1 Medication Use, Depression, and Anxiety Among US Adults With Diabetes: National Health Interview Survey, 2024-2025

**Jade Cruz**
UC San Diego, Biostatistics MS · Student analyst with Dennis R. Trinidad, PhD, MPH
Status: analysis complete; manuscript in progress

---

## Key Points

**Question** What sociodemographic and clinical factors are associated with GLP-1 medication use among US adults with diagnosed diabetes, and are depression and anxiety associated with use after adjustment for these factors, including body mass index (BMI)?

**Findings** In this cross-sectional study of 6,397 adults with diabetes, GLP-1 use rose from 26.5% in 2024 to 29.9% in 2025. Lifetime depression was associated with higher crude odds of use, but not after adjustment (odds ratio [OR], 1.12; 95% CI, 0.95-1.31). Sociodemographic differences in use were unchanged after accounting for depression and anxiety.

**Meaning** Who uses GLP-1 medications appears to reflect age, BMI, and sociodemographic factors rather than mental health history.

---

## Background

Adults with diabetes are about twice as likely as those without diabetes to experience depression, and depression in turn makes it harder to manage blood glucose. GLP-1 RAs lower glucose and promote weight loss, and use has risen sharply in recent years. What makes the mental health question interesting is that the evidence points in both directions. Some studies suggest mood benefits, possibly through weight loss or direct effects on the brain, while regulators have reviewed reports of psychiatric adverse events. A nationally representative description of who uses these drugs, and how use relates to mental health, is a first step.

## Methods

### Data and Population
We used the 2024 and 2025 National Health Interview Survey (NHIS) Sample Adult public-use files. NHIS is an annual, nationally representative, cross-sectional household survey of the US civilian noninstitutionalized population conducted by the National Center for Health Statistics (NCHS). The GLP-1 question was asked only of adults told they had prediabetes or diabetes. The primary population was adults with diagnosed diabetes who answered the GLP-1 question (2024, n = 3,702; 2025, n = 2,695). Reporting follows STROBE guidance for cross-sectional studies.

### Measures
**Outcome.** GLP-1 use was a yes response to "Other than insulin, are you taking any injectable medications to lower your blood sugar or lose weight?"

**Mental health.** In both years, ever being told by a health professional of depression or an anxiety disorder. In 2025, current symptoms on the Patient Health Questionnaire-8 (PHQ-8) and Generalized Anxiety Disorder-7 (GAD-7), with scores of 10 or higher (NCHS categories) defining a positive screen.

**Covariates.** Age (18-49, 50-64, ≥65 years), sex, race and ethnicity, education, NCHS BMI category (underweight or healthy, overweight, obesity), and urbanicity. Pooled models also adjusted for survey year. Small groups were combined to keep estimates stable. Variable names and coding are in `docs/variable_map.md`.

### Statistical Analysis
All estimates used the sample adult weights, strata, and primary sampling units. Subgroups were analyzed as domains of the full design. For pooled analyses, weights were divided by 2. We estimated weighted prevalence of GLP-1 use with Korn-Graubard 95% CIs. Survey-weighted logistic regression estimated unadjusted and adjusted odds of GLP-1 use for each mental health measure, with both models fit in the same respondents. To test whether sociodemographic differences hold up after accounting for mental health, we fit three adjusted models that each included sociodemographic factors and BMI: Model 1 added depression, Model 2 added anxiety, and Model 3 added both. These models were fit in the combined 2024-2025 data (controlling for survey year) and separately for 2024 and 2025. Sensitivity analyses added insurance and income, added current insulin and oral diabetes medication use, estimated prevalence ratios with survey-weighted Poisson regression, stratified by sex with a design-based interaction test, fit an unweighted model, and broadened the population to prediabetes or diabetes. Analyses used R with the survey package (`analysis/glp1_mental_health.Rmd`).

### Validation
Weighted 2024 estimates reproduced NCHS Data Brief 537 exactly (eg, 26.5% overall; 33.3% at ages 50-64; 12.1% among non-Hispanic Asian adults). The team's earlier unweighted 2024 analysis was reproduced and then corrected step by step. Replacing a BMI calculation that treated NHIS special codes as values changed little. Adding the survey design widened CIs and removed the sex difference in 2024 (OR for female, 1.21 unweighted vs 1.02 weighted). The depression and anxiety labels in the team's diabetes table had been swapped.

## Results

### GLP-1 Use by Group
Among adults with diagnosed diabetes, GLP-1 use rose from 26.5% (95% CI, 24.7%-28.5%) in 2024 to 29.9% (95% CI, 27.7%-32.1%) in 2025.

**Table 2 (excerpt).** Weighted Prevalence of GLP-1 Use Among US Adults With Diagnosed Diabetes

| Characteristic | 2024, % (95% CI) | 2025, % (95% CI) |
| --- | --- | --- |
| Overall | 26.5 (24.7-28.5) | 29.9 (27.7-32.1) |
| Age 18-49 y | 28.9 (23.9-34.2) | 36.3 (30.6-42.4) |
| Age 50-64 y | 33.3 (29.9-36.9) | 38.4 (34.5-42.5) |
| Age ≥65 y | 20.8 (18.5-23.4) | 20.8 (18.6-23.2) |
| Male | 25.9 (23.1-28.8) | 26.3 (23.6-29.2) |
| Female | 27.2 (24.8-29.8) | 33.4 (30.2-36.8) |
| Non-Hispanic White | 26.2 (24.0-28.4) | 33.5 (30.8-36.3) |
| Non-Hispanic Asian | 12.1 (7.1-18.8) | 10.9 (6.2-17.4) |
| Underweight or healthy weight | 16.3 (12.7-20.6) | 15.8 (12.0-20.3) |
| Obesity | 32.4 (29.7-35.1) | 37.9 (34.9-41.0) |
| Ever told depression | 31.6 (27.8-35.5) | 36.1 (31.6-40.7) |
| Never told depression | 25.1 (22.9-27.3) | 27.8 (25.3-30.4) |

![Figure 1. Weighted prevalence of GLP-1 use by group, 2024 and 2025](figures/fig1_glp1_use_by_group.png)

### Mental Health and GLP-1 Use

**Table 3.** Odds Ratios for GLP-1 Use by Mental Health Measure, Adults With Diagnosed Diabetes

| Measure | Data | Unadjusted OR (95% CI) | Adjusted OR (95% CI) |
| --- | --- | --- | --- |
| Ever told depression | 2024 | 1.35 (1.09-1.67) | 1.23 (0.99-1.52) |
| Ever told anxiety | 2024 | 1.29 (1.03-1.63) | 1.16 (0.92-1.46) |
| Ever told depression | 2025 | 1.44 (1.14-1.81) | 0.98 (0.77-1.25) |
| Ever told anxiety | 2025 | 1.16 (0.91-1.49) | 0.77 (0.59-1.00) |
| PHQ-8 score ≥10 | 2025 | 1.16 (0.85-1.60) | 0.92 (0.65-1.28) |
| GAD-7 score ≥10 | 2025 | 1.08 (0.74-1.57) | 0.81 (0.54-1.20) |
| Ever told depression | 2024-2025 | 1.40 (1.20-1.64) | 1.12 (0.95-1.31) |
| Ever told anxiety | 2024-2025 | 1.23 (1.04-1.45) | 0.95 (0.80-1.14) |

Adjusted for age, sex, race and ethnicity, education, BMI category, and urbanicity (plus survey year when pooled).

![Figure 2. Unadjusted and adjusted odds ratios for GLP-1 use by mental health measure](figures/fig2_mental_health_odds_ratios.png)

### Adjusted Models With Depression, Anxiety, or Both

**Table 4.** Adjusted Odds Ratios for GLP-1 Use, Combined 2024-2025 (n = 6,214)

| Characteristic (reference) | Model 1 OR (95% CI) | Model 2 OR (95% CI) | Model 3 OR (95% CI) |
| --- | --- | --- | --- |
| Ever told depression (no) | 1.12 (0.95-1.31) | Not included | 1.23 (1.02-1.48) |
| Ever told anxiety (no) | Not included | 0.95 (0.80-1.14) | 0.84 (0.68-1.04) |
| Age 50-64 y (18-49 y) | 1.23 (0.99-1.52) | 1.23 (0.99-1.52) | 1.22 (0.98-1.51) |
| Age ≥65 y (18-49 y) | 0.63 (0.51-0.77) | 0.62 (0.50-0.76) | 0.61 (0.50-0.76) |
| Female (male) | 1.27 (1.09-1.47) | 1.29 (1.11-1.49) | 1.27 (1.10-1.48) |
| Hispanic (non-Hispanic White) | 1.08 (0.86-1.35) | 1.06 (0.85-1.33) | 1.07 (0.85-1.34) |
| Non-Hispanic Black (non-Hispanic White) | 0.76 (0.61-0.95) | 0.74 (0.59-0.93) | 0.75 (0.60-0.94) |
| Non-Hispanic Asian (non-Hispanic White) | 0.38 (0.26-0.57) | 0.37 (0.25-0.56) | 0.38 (0.25-0.57) |
| Non-Hispanic other or multiple (non-Hispanic White) | 1.06 (0.69-1.61) | 1.05 (0.69-1.61) | 1.05 (0.69-1.60) |
| Some college (high school or less) | 1.37 (1.16-1.63) | 1.38 (1.16-1.63) | 1.38 (1.16-1.63) |
| Bachelor's degree or higher (high school or less) | 1.38 (1.16-1.65) | 1.37 (1.15-1.64) | 1.38 (1.15-1.65) |
| Overweight (underweight or healthy) | 1.51 (1.20-1.91) | 1.51 (1.20-1.92) | 1.52 (1.20-1.92) |
| Obesity (underweight or healthy) | 2.37 (1.90-2.95) | 2.39 (1.92-2.98) | 2.37 (1.90-2.96) |
| Nonmetropolitan (metropolitan) | 1.09 (0.92-1.29) | 1.09 (0.92-1.30) | 1.09 (0.92-1.30) |

All models include sociodemographic factors, BMI category, and survey year. Model 1 adds depression, Model 2 adds anxiety, and Model 3 adds both (mutually adjusted). All three models use the same respondents.

![Figure 3. Adjusted odds ratios for GLP-1 use with depression (Model 1), anxiety (Model 2), or both (Model 3)](figures/fig3_models_1_to_3.png)

**By survey year (Tables 5 and 6 in `results/tables.md`).** In 2024 (n = 3,591), neither depression (Model 1 OR, 1.22; 95% CI, 0.99-1.51) nor anxiety (Model 2 OR, 1.16; 95% CI, 0.92-1.46) was clearly associated with use, and women and men did not differ (OR, 1.01). In 2025 (n = 2,623), depression was not associated with use (Model 1 OR, 0.98; 95% CI, 0.77-1.25); anxiety was associated with lower odds when mutually adjusted for depression (Model 3 OR, 0.69; 95% CI, 0.51-0.93); and use was higher among women (OR, 1.65; 95% CI, 1.33-2.04) and lower among non-Hispanic Black (OR, 0.51) and non-Hispanic Asian (OR, 0.25) adults than non-Hispanic White adults. Obesity was the strongest correlate in both years (OR, 2.10 in 2024; 2.82 in 2025). The 2025 anxiety finding was not seen in 2024 or in the combined data and should be interpreted cautiously.

### Sensitivity Analyses
Results were similar when adding current insulin and oral diabetes medication use (depression OR, 1.11; anxiety OR, 0.96), using prevalence ratios (depression PR, 1.07; 95% CI, 0.97-1.19), and stratifying by sex (interaction P = .25 for depression, .26 for anxiety). The depression association became borderline significant when adding insurance and income (OR, 1.21; 95% CI, 1.03-1.42) and in the prediabetes-or-diabetes population (OR, 1.17; 95% CI, 1.01-1.34). The unweighted model gave a narrower CI (OR, 1.17; 95% CI, 1.02-1.33), which explains why earlier unweighted results appeared significant.

## Limitations
- Cross-sectional design: the order of GLP-1 use and mental health conditions is unknown, and reverse causation is possible.
- The GLP-1 item covers any non-insulin injectable for blood sugar or weight and misses oral semaglutide.
- Only adults with prediabetes or diabetes were asked, so use for weight loss alone is not captured.
- Lifetime diagnoses may predate GLP-1 use; PHQ-8 and GAD-7 are screening tools and were asked in 2025 only.
- Height, weight, diagnoses, and medication use are self-reported.
- Residual confounding by diabetes duration, glycemic control, other medications, and health care use.
- Several measures, years, and models were tested, so single borderline results should be interpreted with caution.

## Next Steps
- Team decisions: primary population (diabetes only vs prediabetes or diabetes) and whether insurance and income belong in the main model.
- Explore the 2025 increase in use among women.
- Draft the manuscript.
