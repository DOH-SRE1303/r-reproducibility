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


Run `renv::init()`, install `knitr`, then run `renv::snapshot()`; commit the generated `renv.lock`. On a fresh clone, run `renv::restore()`. Record the R version, Posit Package Manager snapshot URL (if used), and system requirements.
