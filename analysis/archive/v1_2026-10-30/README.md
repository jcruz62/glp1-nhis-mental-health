# Version 1 analysis (Oct 30, 2026), superseded

The first full analysis, presented at the Oct 30 team meeting. Kept for the record. The current analysis is `analysis/glp1_mental_health.Rmd`.

- `nhis_glp1_analysis.R`: data prep, survey design, weighted tables, survey-weighted logistic regression (2024, 2025, pooled), sensitivity analyses, figures.
- `nhis_glp1_report.Rmd`: sources the script and knits the report.

**Differences from the current version**
- Finer categories (4 age groups, 6 race groups, 4 BMI groups) with NCHS reliability flags.
- PHQ-8 and GAD-7 scored from the items rather than NCHS categories.
- Included a replication of the team's model specification (weighted) and a reverse-direction model (mental health as the outcome).
- Did not include Table 1 by GLP-1 use, the Model 1 vs Model 2 comparison, or the full unweighted reproduction of the team's results.

To run: put `adult24.csv` and `adult25.csv` in a `data/` folder next to these files, then knit the Rmd. The script expects the earlier folder layout and is not maintained.
