# Presentation at Sciences Po (2026)

Quarto/reveal.js presentation. Source is in `presentation/index.qmd`, which pulls in the slide modules `presentation/NN-*.md`.

## Render

```
bash run.sh            # or: bash presentation/render_presentation.sh
```

Output goes to `_html/`. On push to `main`, the GitHub Actions workflow renders the slides, creates a PDF with decktape, and deploys both to GitHub Pages.

## Interactive environment

```
bash run-interactive.sh   # RStudio in rocker/verse on http://localhost:8787
```
