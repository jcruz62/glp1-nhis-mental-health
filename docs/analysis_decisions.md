# Analysis decisions

Choices made in the analysis, why, and which are still open for the team.

## Decisions made

| # | Decision | Reason |
|---|---|---|
| 1 | Main population = adults with prediabetes or diagnosed diabetes (changed Dec 2026) | Dr. Trinidad's decision (Dec 1, 2026 email): everyone NHIS asked the GLP-1 question. Diagnosed diabetes only (used through Nov 2026, and by the NCHS data brief) is now a sensitivity analysis and is used for the NCHS check. |
| 2 | GLP-1 use is the outcome; mental health measures are explanatory variables | Matches the team's models and Dr. Trinidad's request (how GLP-1 use differs across groups and whether that holds up after accounting for mental health) |
| 3 | Survey-weighted analysis throughout; subgroups as domains of the full design | Needed for U.S. estimates and honest CIs |
| 4 | Pooled weights = `WTFA_A / 2` | NCHS rule for pooling 2 years; 2024 and 2025 strata codes do not overlap |
| 5 | Age 18-49 combined; underweight combined with healthy weight; AIAN combined with other or multiple race | Groups too small for stable estimates (eg, 36 adults with diabetes aged 18-29 in 2024) |
| 6 | NCHS `BMICAT_A` instead of BMI computed from height and weight | Handles hidden extreme values; see `team_2024_audit.md` |
| 7 | PHQ-8 and GAD-7 ≥10 from NCHS categories (`PHQCAT_A`, `GADCAT_A`) | Official scoring; matches hand-scored items exactly |
| 8 | Complete-case analysis | Under 2% missing for every covariate (PHQ-8 3.3%, GAD-7 3.2%) |
| 9 | Refused, not ascertained, don't know (7, 8, 9) set to missing | NHIS convention |
| 10 | Insurance and income in sensitivity analyses only | Possible over-adjustment (they may sit on the path to access) |
| 11 | Hopelessness, social support and counseling not modeled | Single items or narrow universes; PHQ-8 and GAD-7 are stronger 2025 measures |
| 12 | One model per mental health measure (Table 3); Models 1-3 in Tables 4-6 add depression, anxiety, or both to the full covariate set | Requested by Dr. Trinidad (Nov 2026); separates each association from their mutual adjustment |
| 16 | Model 3 (depression and anxiety together, controlling for survey year) is the main model | Dr. Trinidad (Dec 2026) |
| 17 | Model 4 = Model 3 + diabetes status (diagnosed diabetes vs prediabetes) | Diagnosed diabetes is the strongest driver of GLP-1 prescribing (OR about 5.6), so this checks that the mental health results are not just reflecting who has diabetes |
| 13 | Combined 2024-2025 data are the primary analysis; 2024-only and 2025-only models are reported alongside | Requested by Dr. Trinidad (Nov 2026) |
| 14 | PHQ-8 and GAD-7 excluded from the descriptive tables (Tables 1-2) | Collected in 2025 only; kept in Table 3 |
| 15 | Five race and ethnicity groups retained (NH White, Hispanic, NH Black, NH Asian, NH other or multiple) | Dr. Trinidad decided against collapsing to four groups |

## Shared model specification for the team

So results are comparable across teammates and years:

- **Outcome:** `DIBGLP_A` (1 = yes, 0 = no; 7/8/9 missing)
- **Population:** `DIBEV_A` = 1, or `PREDIB_A` = 1 and `DIBEV_A` = 2 (prediabetes or diagnosed diabetes)
- **Model:** survey-weighted logistic regression (`svyglm`, quasibinomial) with `WTFA_A`, `PSTRAT`, `PPSU` (pooled: `WTFA_A / 2`)
- **Covariates:** age 18-49 (ref) / 50-64 / ≥65; sex; race and ethnicity (NH White ref, Hispanic, NH Black, NH Asian, NH other or multiple incl. AIAN); education (HS or less ref, some college, bachelor's+); `BMICAT_A` (underweight or healthy ref, overweight, obesity); urbanicity (metro ref); survey year when pooled; diabetes status (prediabetes ref) in Model 4
- **Mental health:** one model per measure (`DEPEV_A`, `ANXEV_A`; 2025 also `PHQCAT_A` and `GADCAT_A` ≥ moderate)
- **Missing data:** complete cases

If the team prefers the original groupings (4 age groups, 6 race groups, 4 BMI groups) for continuity, keep the survey design and NCHS BMI. That version is column 3 of Table R3.

## Open questions for the team

- [x] Primary population: prediabetes or diabetes (Dr. Trinidad, Dec 1, 2026)
- [ ] Should insurance and income go in the main model?
- [ ] Explore the 2025 increase in GLP-1 use among women?
- [ ] Add a survey-weighted (Rao-Scott) chi-square test to Table 2?
- [ ] Next analyses: prevalence ratios as the main measure; PHQ-8 and GAD-7 as continuous scores; formal test of 2024 vs 2025 change by group
