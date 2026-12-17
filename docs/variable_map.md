# Variable map

NHIS Sample Adult files, 2024 and 2025. Codes 7, 8, 9 (refused, not ascertained, don't know) are set to missing unless noted.

| Concept | NHIS variable | Year(s) | Coding used | Notes |
|---|---|---|---|---|
| Survey weight | `WTFA_A` | 2024, 2025 | As is; pooled weight = `WTFA_A / 2` | Sample adult final weight |
| Strata | `PSTRAT` | 2024, 2025 | As is | Codes do not overlap across years |
| PSU | `PPSU` | 2024, 2025 | As is | `nest = TRUE` |
| Diabetes diagnosis | `DIBEV_A` | 2024, 2025 | 1 = yes | Main population (with prediabetes); diabetes-only sensitivity population; Model 4 covariate |
| Prediabetes | `PREDIB_A` | 2024, 2025 | 1 = yes and `DIBEV_A` = 2 | Main population (with diagnosed diabetes); reference group for diabetes status in Model 4 |
| GLP-1 use | `DIBGLP_A` | 2024, 2025 | 1 = yes, 2 = no | Any non-insulin injectable to lower blood sugar or lose weight; asked only of adults with prediabetes or diabetes |
| Ever told depression | `DEPEV_A` | 2024, 2025 | 1 = yes, 2 = no | Lifetime diagnosis |
| Ever told anxiety | `ANXEV_A` | 2024, 2025 | 1 = yes, 2 = no | Lifetime diagnosis |
| PHQ-8 category | `PHQCAT_A` | 2025 | 3-4 = score ≥10; 1-2 = <10; 8 = missing | Matches hand-scored PHQ-8 items exactly |
| GAD-7 category | `GADCAT_A` | 2025 | 3-4 = score ≥10; 1-2 = <10; 8 = missing | Matches hand-scored GAD-7 items exactly |
| Age | `AGEP_A` | 2024, 2025 | 18-49, 50-64, ≥65 | 85 = 85+; 97-99 missing |
| Sex | `SEX_A` | 2024, 2025 | 1 = male, 2 = female | |
| Race and ethnicity | `HISPALLP_A` | 2024, 2025 | 2 NH White; 1 Hispanic; 3 NH Black; 4 NH Asian; 5-7 NH other or multiple | AIAN (5-6) combined because of small numbers |
| Education | `EDUCP_A` | 2024, 2025 | 0-4 HS or less; 5-7 some college; 8-11 bachelor's+ | 97-99 missing |
| BMI category | `BMICAT_A` | 2024, 2025 | 1-2 underweight or healthy; 3 overweight; 4 obesity | NCHS category; handles hidden extreme heights and weights |
| Height, weight | `HEIGHTTC_A`, `WEIGHTLBTC_A` | 2024 | Team's BMI = weight × 703 / height² | Reproduction only. Codes 96-99 and 996-999 are special codes, so this misclassifies about 5% of adults with diabetes |
| Urbanicity | `URBRRL23` | 2024, 2025 | 1-3 metropolitan; 4 nonmetropolitan | 2023 NCHS urban-rural classification |
| Insurance, <65 | `COVER_A` | 2024, 2025 | 1 private; 2 public; 3 other; 4 uninsured | Sensitivity analysis only |
| Insurance, ≥65 | `COVER65_A` | 2024, 2025 | 1 private; 2-4 public (dual, Medicare); 5 other; 6 uninsured | Sensitivity analysis only |
| Family income | `POVRATTC_A` | 2024, 2025 | <100%, 100-199%, 200-399%, ≥400% of FPL | NCHS-imputed ratio; sensitivity analysis only |
| Insulin now | `DIBINS_A` | 2024, 2025 | 1 = yes, 2 = no | Diabetes severity marker; sensitivity analysis |
| Diabetes pills now | `DIBPILL_A` | 2024, 2025 | 1 = yes, 2 = no | Diabetes severity marker; sensitivity analysis |
