# Reproducible R Workflow Demo

This ZIP contains a Quarto Revealjs slide project and a staged R demo project.

- `slides/`: Quarto source, styling, and GitHub Pages workflow.
- `project-stages/01...06/`: successive snapshots for walking through the project build.
- `project-stages/complete-project/`: full example project.

Open the stage folders in order to show how each decision adds to the same small workflow. Each stage is intentionally shallow and keeps nesting within three levels. The final project reads `datasets::airquality`, writes a clean CSV and a monthly summary, and renders a Quarto report from `main.R`.

Before presenting, initialize the complete project’s `renv` environment and commit the generated `renv.lock` on the machine used for the live demo. This kit leaves lockfile generation to that environment so the lock captures the actual R version, package versions, and configured repository.

For GitHub Pages, run `quarto publish gh-pages` once from `slides/` to generate `_publish.yml`, commit it, and enable Actions write permissions. The included slide workflow handles subsequent pushes.
