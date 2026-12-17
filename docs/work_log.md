# Work log

Record of the work on this project, including work in progress.

## Oct 14-18, 2026: Project start
- Assigned to the GLP-1 and mental health project with Dr. Dennis Trinidad (PI) and teammates Anthony Gonzalez and Yiyi Zhu.
- First team meeting Oct 16. Dr. Trinidad shared the team's 2024 NHIS background files (SPSS table, crosstabs, logistic regression).
- Requests from Dr. Trinidad (email after the first meeting): reproduce the output with the 2025 NHIS, definitely the Table and the Logistic Regression, and suggest ways to improve the analyses of GLP-1 use across sociodemographic groups and how those differences hold up after accounting for mental health.

## Oct 30, 2026: First full analysis (version 1)
- Audited the team's 2024 output (`docs/team_2024_audit.md`): unweighted estimates, mislabeled population, swapped depression and anxiety labels in the diabetes table, CI typos, unflagged small cells.
- Confirmed NHIS 2024 and 2025 variables, including the new 2025 PHQ-8 and GAD-7 items.
- Wrote the first R analysis (`analysis/archive/v1_2026-10-30/`): survey design, weighted table, survey-weighted logistic regression for 2024, 2025 and pooled, sensitivity analyses.
- Validated against NCHS Data Brief 537: exact match. Knitted on the real data.
- Presented results at the Oct 30 team meeting.

## Nov 12-13, 2026: Rebuilt analysis (version 2, current)
- Rewrote the analysis as one Rmd (`analysis/glp1_mental_health.Rmd`) with research goal and objectives, simpler code with documented functions, and JAMA-style booktabs tables and figures.
- Simplified categories so every group is large enough for stable estimates; used NCHS PHQ/GAD categories.
- Added Table 1 (characteristics by GLP-1 use) and Table 4 / Figure 3 (sociodemographic differences before and after adding mental health), which answers Dr. Trinidad's improvement question directly.
- Added prevalence ratios and the prediabetes-or-diabetes population to the sensitivity analyses.
- Reproduced the team's 2024 SPSS results exactly (Tables R1-R3) and corrected them step by step. Found the team's BMI calculation misclassified about 5% of adults.
- Cross-checked every main table independently in Python (`validation/`). All numbers matched.
- Knitted on the real 2024 and 2025 files.

## Nov 17, 2026: Repository
- Added the analysis, figures, all tables, knitted report, variable map, validation notes, audit, decisions and this log.

## Nov 19-20, 2026: Updates after the Nov 13 team meeting
Requests from Dr. Trinidad (emails of Nov 14 and later):
- Use the combined 2024 and 2025 data for analyses; keep Table 2 showing 2024 and 2025 separately.
- Add the overall GLP-1 use percentage to Table 1.
- Remove PHQ-8 and GAD-7 from Tables 1 and 2 (2025 only).
- Fit adjusted models with depression alone, anxiety alone, and both (Models 1-3 in Table 4), keeping BMI and controlling for survey year.
- Keep the five race and ethnicity groups.
- Repeat the adjusted models for 2024 only and 2025 only.

Done:
- Table 1 now opens with overall GLP-1 use (28.2%; 95% CI, 26.8-29.7) and no longer includes PHQ-8 or GAD-7; Table 2 also drops them.
- Table 4 (combined) and new Tables 5 (2024) and 6 (2025) show Models 1-3; Figure 3 compares the three combined models.
- Knitted on the real data; NCHS check still exact. Tables 5 and 6 were recomputed independently in Python and matched, including sample sizes.

## Dec 1-4, 2026: New main population and Model 4
Requests from Dr. Trinidad (Dec 1 email):
- Use everyone asked the GLP-1 question (adults with prediabetes or diagnosed diabetes) as the main population.
- Treat Model 3 (depression and anxiety together, controlling for survey year) as the main model.

Done:
- Rmd updated: main population is prediabetes or diabetes (n = 12,910); diabetes status added to Tables 1-2 and Figure 1; Model 4 (Model 3 + diabetes status) added to Tables 4-6 and Figure 3; diabetes-only results moved to eTable 1. The NCHS check still uses adults with diagnosed diabetes and still matches exactly.
- Knitted on the real data (Dec 4); figures exported.

## Dec 11, 2026: Results sent to Dr. Trinidad
- Emailed Dr. Trinidad (cc Anthony and Yiyi) an Excel file of Tables 1, 2 and 4 and Figure 3 (Models 1-4), and asked about a manuscript or abstract.

## Dec 16, 2026: Repository update
- Brought the repository up to date with the Dec 4 analysis: Rmd, knitted report, tables, figures, README, report and docs.
- Updated `validation/cross_check_main_tables.py` for the new population and Models 1-4; every value matched.
- Fixed Table R3 column 3, which the Dec 4 knit had fit in the wider population (see `docs/validation.md`).

## In progress
- Waiting on Dr. Trinidad about a manuscript or abstract.
- Re-knit the report so the HTML picks up the Table R3 fix.
- Open team questions in `docs/analysis_decisions.md` (insurance and income in the main model).
- Code cleanup: name every function argument throughout the Rmd.
