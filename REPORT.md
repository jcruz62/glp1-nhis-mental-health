# GLP-1 Medication Use, Depression, and Anxiety Among US Adults With Prediabetes or Diabetes: National Health Interview Survey, 2024-2025

**Jade Cruz**
UC San Diego, Biostatistics MS · Student analyst with Dennis R. Trinidad, PhD, MPH
Status: analysis complete (updated December 2026); manuscript or abstract to be decided with Dr. Trinidad

---

## Key Points

**Question** What sociodemographic and clinical factors are associated with GLP-1 medication use among US adults with prediabetes or diagnosed diabetes, and are depression and anxiety associated with use after adjustment for these factors, including body mass index (BMI)?

**Findings** In this cross-sectional study of 12,910 adults with prediabetes or diabetes, GLP-1 use rose from 16.3% in 2024 to 18.9% in 2025 and was 3 to 4 times higher with diagnosed diabetes than with prediabetes. In the main model, lifetime depression was associated with modestly higher odds of use (odds ratio [OR], 1.22; 95% CI, 1.05-1.43) and anxiety was not (OR, 0.93; 95% CI, 0.79-1.10). Sociodemographic differences in use were unchanged after accounting for depression and anxiety.

**Meaning** Who uses GLP-1 medications mainly reflects diabetes status, BMI, age, and sociodemographic factors; a history of depression is associated with somewhat higher use.

---

## Background

Adults with diabetes are about twice as likely as those without diabetes to experience depression, and depression in turn makes it harder to manage blood glucose. GLP-1 RAs lower glucose and promote weight loss, and use has risen sharply in recent years. What makes the mental health question interesting is that the evidence points in both directions. Some studies suggest mood benefits, possibly through weight loss or direct effects on the brain, while regulators have reviewed reports of psychiatric adverse events. A nationally representative description of who uses these drugs, and how use relates to mental health, is a first step.

## Methods

### Data and Population
We used the 2024 and 2025 National Health Interview Survey (NHIS) Sample Adult public-use files. NHIS is an annual, nationally representative, cross-sectional household survey of the US civilian noninstitutionalized population conducted by the National Center for Health Statistics (NCHS). The GLP-1 question was asked only of adults told they had prediabetes or diabetes. The primary population was all adults with prediabetes or diagnosed diabetes who answered the GLP-1 question (2024, n = 7,317; 2025, n = 5,593), as decided by Dr. Trinidad in December 2026. Adults with diagnosed diabetes only (n = 6,397), the population used in earlier versions and in the NCHS data brief, were analyzed as a sensitivity analysis. Reporting follows STROBE guidance for cross-sectional studies.

### Measures
**Outcome.** GLP-1 use was a yes response to "Other than insulin, are you taking any injectable medications to lower your blood sugar or lose weight?"

**Mental health.** In both years, ever being told by a health professional of depression or an anxiety disorder. In 2025, current symptoms on the Patient Health Questionnaire-8 (PHQ-8) and Generalized Anxiety Disorder-7 (GAD-7), with scores of 10 or higher (NCHS categories) defining a positive screen.

**Covariates.** Age (18-49, 50-64, ≥65 years), sex, race and ethnicity, education, NCHS BMI category (underweight or healthy, overweight, obesity), and urbanicity. Pooled models also adjusted for survey year. Model 4 added diabetes status (diagnosed diabetes vs prediabetes). Small groups were combined to keep estimates stable. Variable names and coding are in `docs/variable_map.md`.

### Statistical Analysis
All estimates used the sample adult weights, strata, and primary sampling units. Subgroups were analyzed as domains of the full design. For pooled analyses, weights were divided by 2. We estimated weighted prevalence of GLP-1 use with Korn-Graubard 95% CIs. Survey-weighted logistic regression estimated unadjusted and adjusted odds of GLP-1 use for each mental health measure, with both models fit in the same respondents. To test whether sociodemographic differences hold up after accounting for mental health, we fit four adjusted models that each included sociodemographic factors and BMI: Model 1 added depression, Model 2 added anxiety, Model 3 (the main model) added both, and Model 4 added diabetes status to Model 3. These models were fit in the combined 2024-2025 data (controlling for survey year) and separately for 2024 and 2025. Sensitivity analyses added insurance and income, added current insulin and oral diabetes medication use, estimated prevalence ratios with survey-weighted Poisson regression, stratified by sex with a design-based interaction test, fit an unweighted model, adjusted for diabetes status, and restricted the population to diagnosed diabetes. Analyses used R with the survey package (`analysis/glp1_mental_health.Rmd`).

### Validation
Weighted 2024 estimates among adults with diagnosed diabetes reproduced NCHS Data Brief 537 exactly (eg, 26.5% overall; 33.3% at ages 50-64; 12.1% among non-Hispanic Asian adults). The team's earlier unweighted 2024 analysis was reproduced and then corrected step by step. Replacing a BMI calculation that treated NHIS special codes as values changed little. Adding the survey design widened CIs and removed the sex difference in 2024 (OR for female, 1.21 unweighted vs 1.02 weighted). The depression and anxiety labels in the team's diabetes table had been swapped. All main tables for the current population were recomputed independently in Python, and every point estimate and sample size matched.

## Results

### GLP-1 Use by Group
Among adults with prediabetes or diabetes, GLP-1 use rose from 16.3% (95% CI, 15.1%-17.4%) in 2024 to 18.9% (95% CI, 17.7%-20.2%) in 2025 (17.6% across both years). Use was 26.5% and 29.9% among adults with diagnosed diabetes, matching NCHS, and 6.1% and 8.9% among adults with prediabetes.

**Table 2 (excerpt).** Weighted Prevalence of GLP-1 Use Among US Adults With Prediabetes or Diabetes

| Characteristic | 2024, % (95% CI) | 2025, % (95% CI) |
| --- | --- | --- |
| Overall | 16.3 (15.1-17.4) | 18.9 (17.7-20.2) |
| Prediabetes | 6.1 (5.2-7.2) | 8.9 (7.7-10.3) |
| Diagnosed diabetes | 26.5 (24.7-28.5) | 29.9 (27.7-32.1) |
| Age 18-49 y | 14.3 (12.1-16.7) | 20.2 (17.5-23.0) |
| Age 50-64 y | 21.4 (19.4-23.6) | 23.7 (21.4-26.1) |
| Age ≥65 y | 13.3 (11.9-14.9) | 14.3 (12.8-15.8) |
| Male | 15.8 (14.2-17.6) | 16.7 (15.1-18.4) |
| Female | 16.6 (15.2-18.2) | 20.9 (19.1-22.8) |
| Non-Hispanic White | 16.1 (14.9-17.5) | 21.4 (19.8-23.0) |
| Non-Hispanic Asian | 8.2 (5.5-11.6) | 7.5 (4.6-11.4) |
| Underweight or healthy weight | 9.0 (7.1-11.3) | 9.3 (7.2-11.8) |
| Obesity | 20.0 (18.4-21.7) | 23.6 (21.9-25.5) |
| Ever told depression | 19.6 (17.3-22.1) | 23.3 (20.7-26.0) |
| Never told depression | 15.2 (13.9-16.5) | 17.5 (16.1-19.0) |

![Figure 1. Weighted prevalence of GLP-1 use by group, 2024 and 2025](figures/fig1_glp1_use_by_group.png)

### Mental Health and GLP-1 Use

**Table 3.** Odds Ratios for GLP-1 Use by Mental Health Measure, Adults With Prediabetes or Diabetes

| Measure | Data | Unadjusted OR (95% CI) | Adjusted OR (95% CI) |
| --- | --- | --- | --- |
| Ever told depression | 2024 | 1.35 (1.13-1.61) | 1.27 (1.05-1.52) |
| Ever told anxiety | 2024 | 1.23 (1.02-1.49) | 1.17 (0.96-1.42) |
| Ever told depression | 2025 | 1.41 (1.18-1.69) | 1.11 (0.92-1.34) |
| Ever told anxiety | 2025 | 1.23 (1.01-1.50) | 0.96 (0.78-1.19) |
| PHQ-8 score ≥10 | 2025 | 1.13 (0.87-1.47) | 0.93 (0.71-1.21) |
| GAD-7 score ≥10 | 2025 | 1.00 (0.74-1.36) | 0.82 (0.60-1.13) |
| Ever told depression | 2024-2025 | 1.38 (1.21-1.56) | 1.18 (1.03-1.35) |
| Ever told anxiety | 2024-2025 | 1.23 (1.07-1.42) | 1.05 (0.91-1.21) |

Adjusted for age, sex, race and ethnicity, education, BMI category, and urbanicity (plus survey year when pooled).

![Figure 2. Unadjusted and adjusted odds ratios for GLP-1 use by mental health measure](figures/fig2_mental_health_odds_ratios.png)

### Adjusted Models 1-4

**Table 4.** Adjusted Odds Ratios for GLP-1 Use, Combined 2024-2025 (n = 12,575)

| Characteristic (reference) | Model 1 OR (95% CI) | Model 2 OR (95% CI) | Model 3 OR (95% CI) | Model 4 OR (95% CI) |
| --- | --- | --- | --- | --- |
| Ever told depression (no) | 1.18 (1.03-1.35) | Not included | 1.22 (1.05-1.43) | 1.20 (1.02-1.41) |
| Ever told anxiety (no) | Not included | 1.05 (0.91-1.22) | 0.93 (0.79-1.10) | 0.95 (0.79-1.14) |
| Age 50-64 y (18-49 y) | 1.46 (1.25-1.71) | 1.45 (1.24-1.70) | 1.45 (1.24-1.70) | 1.19 (1.01-1.41) |
| Age ≥65 y (18-49 y) | 0.87 (0.74-1.03) | 0.86 (0.73-1.02) | 0.87 (0.73-1.03) | 0.61 (0.51-0.72) |
| Female (male) | 1.19 (1.05-1.34) | 1.20 (1.06-1.36) | 1.19 (1.05-1.34) | 1.35 (1.19-1.53) |
| Hispanic (non-Hispanic White) | 1.03 (0.86-1.24) | 1.02 (0.85-1.23) | 1.03 (0.85-1.24) | 1.00 (0.83-1.21) |
| Non-Hispanic Black (non-Hispanic White) | 0.80 (0.66-0.96) | 0.78 (0.65-0.94) | 0.79 (0.66-0.96) | 0.75 (0.62-0.91) |
| Non-Hispanic Asian (non-Hispanic White) | 0.45 (0.33-0.63) | 0.44 (0.32-0.61) | 0.45 (0.33-0.63) | 0.43 (0.31-0.61) |
| Non-Hispanic other or multiple (non-Hispanic White) | 1.14 (0.83-1.58) | 1.14 (0.83-1.57) | 1.14 (0.83-1.58) | 1.14 (0.79-1.64) |
| Some college (high school or less) | 1.14 (1.00-1.31) | 1.14 (1.00-1.31) | 1.14 (1.00-1.31) | 1.26 (1.10-1.46) |
| Bachelor's degree or higher (high school or less) | 1.22 (1.06-1.42) | 1.22 (1.05-1.41) | 1.22 (1.05-1.42) | 1.51 (1.29-1.76) |
| Overweight (underweight or healthy) | 1.76 (1.43-2.17) | 1.76 (1.43-2.16) | 1.77 (1.43-2.17) | 1.78 (1.44-2.21) |
| Obesity (underweight or healthy) | 2.47 (2.03-3.00) | 2.48 (2.04-3.01) | 2.47 (2.03-3.00) | 2.50 (2.05-3.04) |
| Nonmetropolitan (metropolitan) | 1.16 (1.01-1.34) | 1.17 (1.02-1.34) | 1.16 (1.01-1.34) | 1.04 (0.90-1.20) |
| Diagnosed diabetes (prediabetes) | Not included | Not included | Not included | 5.56 (4.83-6.41) |

All models include sociodemographic factors, BMI category, and survey year. Model 1 adds depression, Model 2 adds anxiety, Model 3 adds both (mutually adjusted), and Model 4 adds diabetes status to Model 3. All four models use the same respondents.

![Figure 3. Adjusted odds ratios for GLP-1 use, Models 1-4](figures/fig3_models_1_to_4.png)

Sociodemographic estimates were nearly identical across Models 1-3, so depression and anxiety do not explain sociodemographic differences in use. Diagnosed diabetes was the strongest correlate (Model 4 OR, 5.56). Adding it strengthened the associations with female sex and education and lowered those with older age, because these groups differ in how many have diagnosed diabetes; the depression estimate barely moved (1.22 to 1.20).

**By survey year (Tables 5 and 6 in `results/tables.md`).** In 2024 (n = 7,113), Model 3 gave a depression OR of 1.24 (95% CI, 1.00-1.54) and an anxiety OR of 1.03 (0.81-1.29); women and men did not differ (OR, 1.00), and Hispanic adults had higher odds of use than non-Hispanic White adults (OR, 1.46; 1.14-1.87). In 2025 (n = 5,462), depression OR was 1.20 (0.97-1.49) and anxiety 0.87 (0.68-1.10); use was higher among women (OR, 1.38; 1.16-1.63) and lower among Hispanic (0.75), non-Hispanic Black (0.66), and non-Hispanic Asian (0.34) adults than non-Hispanic White adults. Obesity was a strong correlate in both years (OR, 2.31 in 2024; 2.69 in 2025).

### Sensitivity Analyses
With one mental health measure per model, the pooled depression OR was 1.18 (95% CI, 1.03-1.35) and was similar when adding insurance and income (1.23), adding current insulin and oral diabetes medication use (1.16), adjusting for diabetes status (1.17), and as a prevalence ratio (PR, 1.14; 1.03-1.26). It did not differ by sex (interaction P = .49). Restricted to adults with diagnosed diabetes, the earlier main population, the estimate was smaller and its CI included 1 (OR, 1.12; 0.95-1.31). Anxiety estimates were near 1 in every weighted specification.

## Limitations
- Cross-sectional design: the order of GLP-1 use and mental health conditions is unknown, and reverse causation is possible.
- The GLP-1 item covers any non-insulin injectable for blood sugar or weight and misses oral semaglutide.
- Only adults with prediabetes or diabetes were asked, so use for weight loss alone is not captured. Prediabetes and diabetes differ in why GLP-1s are prescribed; Model 4 adjusts for this.
- Lifetime diagnoses may predate GLP-1 use; PHQ-8 and GAD-7 are screening tools and were asked in 2025 only.
- Height, weight, diagnoses, and medication use are self-reported.
- Residual confounding by diabetes duration, glycemic control, other medications, and health care use.
- Several measures, years, and models were tested, so single borderline results should be interpreted with caution.

## Next Steps
- Hear back from Dr. Trinidad on a manuscript or abstract (tables and Figure 3 sent Dec 11, 2026).
- Team decision on whether insurance and income belong in the main model.
- Explore the 2025 increase in use among women.
