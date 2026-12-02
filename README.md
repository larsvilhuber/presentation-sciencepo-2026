# Presentation at Sciences Po (2026)

Quarto/reveal.js presentation. Source is in `presentation/index.qmd`, which includes the slide modules `presentation/NN-*.md` with `{{< include >}}`. Format, theme and the "pane" styles (`::: {.pane .remedy}` etc.) are set in `presentation/_metadata.yml`; layout in `presentation/style.css`. References are in `presentation/references.bib`.

## Building locally

Rendering happens in a project-specific Docker image (R 4.6.2, Quarto 1.11.9, packages from `renv.lock`), configured in `.myconfig.sh`:

```
./build-docker.sh 2026-12-01   # once, or after renv.lock changes (bump the tag in .myconfig.sh)
./run_quarto.sh                # render to _html/ (reuses the RStudio container if running)
./start_rstudio.sh             # RStudio on http://localhost:8787
```

To add an R package: add it to `presentation/dependencies.R`, install it in RStudio (`renv::install()`), `renv::snapshot()`, then rebuild the image with a new tag.

On push to `main`, the GitHub Actions workflow renders the slides with the same R and Quarto versions, creates a PDF with decktape, and deploys both to GitHub Pages.
