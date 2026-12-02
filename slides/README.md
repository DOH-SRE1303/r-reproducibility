# Publishing the slide deck

This is a Quarto Revealjs project. Render locally with `quarto render`. The deck uses standard Quarto Markdown, Mermaid diagrams, progressive code-line highlighting, and Revealjs transitions.

To publish through GitHub Pages, commit this folder to a GitHub repository, run `quarto publish gh-pages` once locally to create `_publish.yml`, commit that file, and enable read/write workflow permissions for GitHub Actions. The included workflow renders and publishes subsequent pushes to `main`.
