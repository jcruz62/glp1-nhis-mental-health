# Validation

Checks run before trusting the results.

## 1. Check against published NCHS estimates
Weighted 2024 GLP-1 use among adults with diagnosed diabetes (the population NCHS published, now a subgroup of the main population) was compared with NCHS Data Brief 537. Every value matched exactly (difference 0.0): 26.5% overall, 25.9% men, 27.2% women, 33.3% ages 50-64, 20.8% ages ≥65, 12.1% non-Hispanic Asian, 32.4% obesity. This confirms the survey design (weights, strata, PSUs) and the recodes. The check is the first table in the knitted report.

## 2. Independent cross-check
`validation/cross_check_main_tables.py` recomputes the main tables separately in Python from the same NHIS files (weighted percentages and weighted logistic regression point estimates). It was rerun on Dec 16, 2026 for the current population (prediabetes or diabetes) and Models 1-4. Every value in Tables 1-6 and the eTable 1 prevalence ratios matched the Dec 4 knitted report to the reported decimal, including sample sizes, for example:

| Where | Estimate | Value |
|---|---|---|
| Table 1 | GLP-1 users with obesity (column %) | 64.3 |
| Table 1 | Users with diagnosed diabetes (column %) | 77.9 |
| Table 2 | 2025, female | 20.9% |
| Table 2 | 2024 / 2025, prediabetes | 6.1% / 8.9% |
| Table 3 | Pooled depression OR, unadjusted / adjusted; n | 1.38 / 1.18; 12,589 |
| Table 3 | 2025 PHQ-8 ≥10, adjusted OR | 0.93 |
| Table 4 | Model 3 depression / anxiety OR; n | 1.22 / 0.93; 12,575 |
| Table 4 | Model 4 diagnosed diabetes / female OR | 5.56 / 1.35 |
| Table 5 (2024) | Model 3 depression / anxiety OR; n | 1.24 / 1.03; 7,113 |
| Table 6 (2025) | Model 3 depression / anxiety / female OR; n | 1.20 / 0.87 / 1.38; 5,462 |
| eTable 1 | Depression / anxiety prevalence ratio | 1.14 / 1.04 |

`python3 validation/cross_check_main_tables.py --diabetes-only` reruns the earlier diabetes-only population.

## 3. Reproduction of the team's 2024 SPSS results
The team's earlier unweighted 2024 table and logistic regression were rebuilt with their coding (Tables R1-R3 in the report).

- **Counts match** the team's document, except one BMI cell that differs by 1 person.
- **Models match** within 0.01 (depression OR 1.22 vs 1.23 reported; anxiety 1.23 vs 1.24).
- **Depression and anxiety labels were swapped** in the team's diabetes-only table: their "Yes" rows match our "No" rows.
- **BMI calculation:** the team computed BMI from height and weight but kept NHIS special codes (height 96-99, weight 996-999) as values. About 5% of adults with diabetes were misclassified, mostly into obesity. The analysis uses NCHS's `BMICAT_A` instead. This changed estimates very little.
- **Survey design matters most:** adding weights, strata and PSUs widened the CIs, and the 2024 female OR fell from 1.21 to 1.02.

## 4. Scoring checks
- PHQ-8 and GAD-7: NCHS categories (`PHQCAT_A`, `GADCAT_A` = 3-4) match hand-scored items with a total of 10 or more exactly. NCHS also categorizes a few respondents with partial answers.
- 2024 and 2025 `PSTRAT` codes do not overlap, so pooling with or without year-specific strata gives the same design.

## 5. Table R3 fix (Dec 2026)
After the population change, column 3 of Table R3 ("+ survey design") was fit in the wider prediabetes-or-diabetes population in the Dec 4 knit, while columns 1-2 use adults with diagnosed diabetes. The Rmd now fits it in adults with diagnosed diabetes (`dmonly_2024`). The report was re-knit on Dec 16, 2026: the corrected values (eg, depression OR 1.23, female 1.02) match `validation/reproduce_team_2024.py` and the Nov 20 version, and every other table is unchanged from the Dec 4 knit.
