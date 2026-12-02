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
`config.R` contains shared, non-sensitive project settings. If the project needs local credentials, use `keyring` with the operating system credential store; cloud automation should use its approved secret store. This example uses built-in data and needs no credentials.

## First-time setup

1. Open `air-quality-demo.Rproj`.
2. Initialize the project environment, install `knitr` for the report, then snapshot and commit the generated `renv.lock`.
3. On a new clone, run `renv::restore()`.
4. Run `source("main.R")`.

The presentation source and rendered HTML are maintained separately from this example analysis project.

## Structure rules

Keep the root readable and nesting to three levels or fewer. Reuse this pattern; do not create empty folders just to match a template. `main.R` is the single workflow entry point.

## Git checkpoints

Use GitHub Desktop or your IDE’s Git client to review changes, stage related files, commit with a descriptive message, and push. The same functions are also available through the Git command line. Keep credentials and restricted data out of Git.
