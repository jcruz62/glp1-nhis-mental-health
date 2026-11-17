# GLP-1 Receptor Agonist Use and Mental Health Among U.S. Adults with Diabetes

**Full write-up:** [REPORT.md](REPORT.md) (JAMA-style: key points, structured abstract, methods, results, discussion)

**Jade Cruz** · UC San Diego, Biostatistics MS · *In progress*

## Research question
Among U.S. adults with diabetes, is **current GLP-1 receptor agonist use** (e.g. semaglutide, liraglutide, tirzepatide) associated with **depression and anxiety symptoms**?

## Data
**National Health Interview Survey (NHIS)**, adult sample: a nationally representative, cross-sectional household survey run by NCHS. All estimates must use the survey **weights, strata and PSUs** so they generalize to U.S. adults.

> **To confirm in the codebook:** which NHIS year(s) ask about GLP-1 / injectable diabetes or weight-loss medication use, and which depression/anxiety measures (e.g. PHQ / GAD symptom scales) are in those same years. Variable names go in `docs/variable_map.md` once confirmed.

## Analysis plan
| Step | Plan |
|---|---|
| Population | Adults with self-reported diagnosed diabetes |
| Exposure | Current GLP-1 RA use (yes/no) |
| Outcomes | Depression symptoms; anxiety symptoms (scale scores and clinical cut-offs) |
| Model | Survey-weighted logistic regression (`survey::svyglm`, quasibinomial), with domain analysis for the diabetes subgroup (don't subset the design) |
| Confounders | Diabetes severity / insulin use, BMI, age, sex, race/ethnicity, income, insurance, comorbidities |

**Key threat: confounding by indication.** People with more severe diabetes or higher BMI are more likely to be prescribed GLP-1s *and* to have worse mental health. Plans to handle it:
- Adjust for severity proxies (insulin use, years since diagnosis, complications).
- Propensity-score weighting as a sensitivity analysis.
- E-values to show how strong unmeasured confounding would have to be to explain the result away.
- The data are cross-sectional, so results are **associations, not causal effects**. Reverse causation is also possible.

## Status
- [x] Research question and confounding diagram
- [ ] Confirm NHIS year(s) and variables
- [ ] Data download and cleaning script
- [ ] Weighted descriptive table (Table 1)
- [ ] Main models and sensitivity analyses
- [ ] Write-up

## Planned layout
```
data/raw/         NHIS files (not committed; downloaded by script)
analysis/         R scripts: 01_clean.R, 02_descriptives.R, 03_models.R
docs/             variable map, codebook notes
figures/, results/
```
