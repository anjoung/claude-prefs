# Research module

Conventions for empirical research projects. This module is off by default. Turn it on in a project
with one line in its `CLAUDE.local.md`: `@~/.claude/claude-prefs/research.md`.

## Folders

Paths are relative to the project root. Use the folders that exist, and do not add a top-level one.

| Folder | Holds |
|---|---|
| `0ado/` | Custom Stata ado files, loaded with `adopath` |
| `1data/` | Raw data, read-only |
| `2scripts/` or `2progs/` | Production code, with one master file that runs the pipeline |
| `3edited/` or `3work/` | Processed data |
| `4analysis/` | `Tables/`, `Figures/` and `logs/` |
| `5docs/` | Plans and reports, in `quality_reports/` |
| `7explorations/` | Experiments, each in its own folder with a README |

- A script in `2scripts/` produces every file in `3edited/` and `4analysis/`. The script header
  lists its inputs and outputs.
- Experiments start in `7explorations/` with no plan and a lower bar: the code runs, the results are
  correct and the goal is written down. Move one to `2scripts/` after review, or archive it with a
  note on why it stopped.
- The Stata master file sets the `root` global by `c(username)`, so each collaborator can keep the
  project in a different place. No other do-file holds an absolute path.

## Languages

1. **Stata** is the default for estimation: `reghdfe`, `esttab`, `coefplot`.
2. **R** for large fixed-effects models and complex figures: `fixest`, `ggplot2`, `data.table`.
3. **Python** for large or complex data work: `pandas`, or `polars` at scale.

Pipeline scripts in Python run top to bottom with `# %%` cells, no `main()` and no
`if __name__ == "__main__":` guard, so that every variable can be inspected.

## Before estimation

1. State the question, the estimand and the source of variation. Name the main threat to it.
2. Check missing values, outliers and types. Give a reason for each transformation.
3. Run descriptive statistics before any regression.
4. Ask me before you set a sample restriction, threshold, imputation, tie-breaking rule or variable
   definition that no plan or message has settled.

## After each merge, join, filter or append that saves a dataset

Report all five checks, even when the result looks obvious:

1. **Row counts** before and after. Flag any change in a 1:1 merge or a left join, a drop over 5% in
   a many-to-one merge, and a drop over 20% in a filter.
2. **Key uniqueness:** `isid` in Stata, `anyDuplicated` in R, `duplicated` in pandas. Pass or fail.
3. **Missing rates** on the outcome and on each variable the step uses. Flag a rate over 5% that the
   previous stage did not have.
4. **Distribution** of each continuous variable the step touches: min, max, mean, median. Flag a mean
   that moves more than 10%, or a min or max that changes sign.
5. **A known benchmark**, such as 50 US states. Flag a gap over 5%. If no benchmark exists, say so.

## Estimation and reporting

- Use robust standard errors. Cluster them in panel data. Never use plain OLS errors on a panel.
- Report the sample size, R-squared, the estimate with its standard error, and its size in real
  units.
- Correct for multiple testing when you test several hypotheses.
- Report every specification you ran. Do not select on significance.
- Claim causation only with an identification argument. Do not extrapolate past the data.
- When you compare Stata with R, match the sample, the variable definitions and the clustering
  first. Default settings differ.
- A methods description covers the estimator with its equation, the standard errors, the diagnostics,
  the transformations and how the sample was built.

## Replication

Match the original result before you extend it.

1. Record the target numbers from the paper, with table and column.
2. Translate line by line. Do not improve the code at this stage.
3. Round your number to the digits the paper prints. A paper that prints -1.632 matches -1.631 to
   -1.633. It does not match -1.628. Compare against these tolerances:

| Quantity | Tolerance |
|---|---|
| Counts | Exact |
| Point estimates | Equal at the digits the paper prints, give or take 1 in the last digit |
| Standard errors | Same as point estimates. For bootstrap or simulated errors, set a tolerance per target and record it with the targets |
| Percentages | Same as point estimates |
| P-values | Same significance level |

4. If a target does not match, find the step that causes the difference and write down what you
   checked. Extend only after every target matches.
