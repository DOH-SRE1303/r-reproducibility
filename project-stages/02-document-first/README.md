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

```mermaid
%%{init: {"htmlLabels": false, "flowchart": {"wrappingWidth": 120}}}%%
flowchart LR
  A[airquality] --> B[main.R]
  B --> C[Clean]
  C --> D[Means]
  D --> E[Report]
```
