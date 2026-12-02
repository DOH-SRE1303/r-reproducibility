# Air quality demo project

## Purpose
A small example for teaching an R workflow that is documented, portable, and easy to rerun.

## Run it
Open `air-quality-demo.Rproj` in RStudio and run `source("main.R")` from the project root.

## Inputs
Uses `datasets::airquality`, which ships with R. No external or restricted input data are needed.

## Outputs
Creates cleaned data, a monthly summary, and an HTML report.

## Workflow
`main.R` sources the numbered scripts in `R/` in order and then renders `reports/summary.qmd` with the Quarto CLI.

## Requirements
- R version recorded for the demo environment
- Quarto CLI available on `PATH`
- Project packages restored from `renv.lock`

## Data and configuration
`config.R` contains shared, nonsecret options. Keep credentials and machine-specific settings in a local `.Renviron` file; never commit it.

## First-time setup

1. Open `air-quality-demo.Rproj`.
2. Initialize the project environment, install `knitr` for the report, then snapshot and commit the generated `renv.lock`.
3. On a new clone, run `renv::restore()`.
4. Run `source("main.R")`.

The separate slide project includes the GitHub Pages publish workflow. This example analysis project is focused on the R workflow.

## Structure rules

Keep the root readable and nesting to three levels or fewer. Reuse this pattern; do not create empty folders just to match a template. `main.R` is the single workflow entry point.

## Git checkpoints

Use `git status`, review `git diff`, stage the files that belong together, commit with a descriptive message, and push. Keep credentials and restricted data out of Git.
