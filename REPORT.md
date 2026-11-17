# GLP-1 Receptor Agonist Use and Depression and Anxiety Symptoms Among US Adults With Diabetes: Study Protocol

**Jade Cruz**
UC San Diego, Biostatistics MS
Study Protocol · Status: in progress (results not yet available)

---

## Key Points

**Question** Among US adults with diabetes, is current use of a glucagon-like peptide-1 receptor agonist (GLP-1 RA) associated with depression or anxiety symptoms?

**Design** A cross-sectional analysis of the National Health Interview Survey (NHIS) using survey-weighted regression, with planned sensitivity analyses for confounding by indication.

**Why It Matters** GLP-1 RAs such as semaglutide, liraglutide and tirzepatide are now among the most widely prescribed diabetes and weight-loss drugs. Reports of both mood benefits and psychiatric adverse events make population-level evidence valuable.

---

## Structured Summary

**Importance** Diabetes and depression often occur together, and each worsens the other. Use of GLP-1 RAs has grown quickly, but evidence about their relationship with mental health in the general US population is limited and mixed.

**Objective** To estimate the association between current GLP-1 RA use and depression and anxiety symptoms among US adults with diagnosed diabetes.

**Design, Setting, and Participants** A cross-sectional study of NHIS adult respondents (a nationally representative household survey) who report diagnosed diabetes. The survey years will be those that include both a GLP-1 RA use item and validated depression and anxiety symptom scales.

**Exposure** Current GLP-1 RA use (yes vs no).

**Main Outcomes and Measures** Depression and anxiety symptoms, analyzed both as continuous scale scores and as binary outcomes at standard clinical cutoffs.

**Planned Analysis** Survey-weighted logistic and linear regression using the NHIS weights, strata and primary sampling units. The diabetes subgroup will be analyzed as a domain within the full design rather than by subsetting the data, so variances stay correct. Models will adjust for age, sex, race and ethnicity, income, insurance, body mass index (BMI), insulin use, diabetes duration and comorbidities.

---

## Background

Adults with diabetes are about twice as likely as those without diabetes to experience depression, and depression in turn makes it harder to manage blood glucose. GLP-1 RAs lower glucose and promote weight loss, and use has risen sharply in recent years. What makes the mental health question interesting is that the evidence points in both directions. Some studies suggest mood benefits, possibly through weight loss or direct effects on the brain, while regulators have reviewed reports of psychiatric adverse events. A nationally representative estimate would help clarify the picture for the average US adult with diabetes.

## Methods

### Data and Variables
The NHIS is conducted by the National Center for Health Statistics. Before analysis, the codebook will be reviewed to confirm (1) which survey years ask about GLP-1 RA or injectable diabetes and weight-loss medication use, and (2) which depression and anxiety measures, such as Patient Health Questionnaire and Generalized Anxiety Disorder scales, were collected in the same years. Variable names and coding will be recorded in `docs/variable_map.md`.

### Confounding by Indication
The main threat to validity is confounding by indication. People with more severe diabetes or a higher BMI are more likely to be prescribed GLP-1 RAs and are also more likely to have worse mental health. If this is not addressed, GLP-1 RA use could look harmful simply because sicker people receive it. Planned approaches:
1. Adjust for severity proxies (insulin use, years since diagnosis and diabetes complications).
2. Use propensity score weighting, combined with survey weights, as a sensitivity analysis.
3. Report E-values, which show how strong an unmeasured confounder would have to be to explain away an observed association.

### Statistical Analysis
Weighted descriptive statistics will compare GLP-1 RA users and nonusers (Table 1). Primary models will be survey-weighted logistic regression for binary outcomes and linear regression for scale scores, reported as odds ratios or mean differences with 95% CIs. Analyses will use R (`survey` package) and 2-sided α = .05.

## Expected Limitations
Because the data are cross-sectional, the study can estimate associations but not causal effects, and reverse causation is possible: people with depression may be more or less likely to start a GLP-1 RA. Medication use and diagnoses are self-reported. Specific agents and treatment duration may not be distinguishable.

## Status
- [x] Research question and confounding framework
- [ ] Confirm NHIS survey years and variables
- [ ] Data download and cleaning
- [ ] Weighted descriptive analysis
- [ ] Primary and sensitivity models
- [ ] Final report
