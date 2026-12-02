# Run once in the project after cloning.
renv::init()
renv::install("knitr")  # needed to execute the Quarto report's R chunk
renv::snapshot()
renv::status()

# On a fresh clone, use: renv::restore()
