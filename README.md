# Pub Quiz Stats

A personal R Markdown report for a recurring pub quiz. It summarises finishing positions, hosting and streaks over time.

- [quizstats.Rmd](quizstats.Rmd) is the report source; `quizstats.html` is the last saved output.
- [code/](code/) contains the data import, cleaning and streak calculations. [renv.lock](renv.lock) records the R dependencies.

**Before re-rendering:** [the import script](code/import_data.R) connects to the original Google Sheet and can write corrected names back to it. Use a separate copy or substitute test data before running the report. The saved HTML does not regenerate itself.

The [MIT licence](LICENSE) covers the original code, not the quiz data or saved report.
