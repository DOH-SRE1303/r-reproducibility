# Reproducible R Workflow Demo

This repository contains a Quarto Revealjs presentation and a staged R demo project.

- `slides/`: Quarto source and styling.
- `project-stages/01...06/`: successive snapshots for walking through the project build.
- `project-stages/complete-project/`: full example project.
- `air-quality-demo-template/`: standalone files to seed a public GitHub template repository.
- Slide output: rendered to `index.html` at the repository root.

Open the stage folders in order to show how each decision adds to the same small workflow. Each stage is intentionally shallow and keeps nesting within three levels. The final project reads `datasets::airquality`, writes a clean CSV and a monthly summary, and renders a Quarto report from `main.R`.

Before presenting, initialize the complete project’s `renv` environment and commit the generated `renv.lock` on the machine used for the live demo. This kit leaves lockfile generation to that environment so the lock captures the actual R version, package versions, and configured repository.

The repository-level `_quarto.yml` points Quarto to the slide source and writes a self-contained `index.html` at the repository root. The HTML is updated manually when the source changes; there is no automated publishing workflow.

To create the public template repository, copy the contents of `air-quality-demo-template/` into a new repository. Generate and commit its `renv.lock` from the R version and package repository you intend to support before marking the repository as a template.
