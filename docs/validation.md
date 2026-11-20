# Validation

Checks run before trusting the results.

## 1. Check against published NCHS estimates
Weighted 2024 GLP-1 use among adults with diagnosed diabetes was compared with NCHS Data Brief 537. Every value matched exactly (difference 0.0): 26.5% overall, 25.9% men, 27.2% women, 33.3% ages 50-64, 20.8% ages ≥65, 12.1% non-Hispanic Asian, 32.4% obesity. This confirms the survey design (weights, strata, PSUs) and the recodes. The check is the first table in the knitted report.

## 2. Independent cross-check
Key estimates were recomputed separately in Python from the same NHIS files (weighted percentages and weighted logistic regression point estimates). The R output matched to the reported decimal, for example:

| Where | Estimate | Value |
|---|---|---|
| Table 1 | GLP-1 users with obesity (column %) | 64.8 |
| Table 2 | 2025, female | 33.4% |
| Table 3 | Pooled depression OR, unadjusted / adjusted | 1.40 / 1.12 |
| Table 3 | 2025 PHQ-8 ≥10, adjusted OR | 0.92 |
| Table 4 | Obesity OR, Model 2 / Model 3 | 2.39 / 2.37 |
| eTable 1 | Depression prevalence ratio | 1.07 |
| Table 5 (2024) | Model 3 depression / anxiety OR; n | 1.20 / 1.03; 3,591 |
| Table 6 (2025) | Model 3 depression / anxiety / female OR; n | 1.21 / 0.69 / 1.65; 2,623 |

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
