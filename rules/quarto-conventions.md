---
paths:
  - "**/*.qmd"
  - "**/_quarto.yml"
---

# Quarto Document Conventions

When creating or modifying Quarto (.qmd) documents or `_quarto.yml` configs, follow these rules to ensure fast rendering. The repo's own
configuration wins wherever it differs from this file.

## PDF Rendering

- **Always set `pdf-engine: pdflatex`** unless the document requires Unicode fonts or OpenType features (in which case use `lualatex` explicitly and note why).
- **Always set `latex-max-runs: 2`** unless the document uses `\ref{}`, `\cite{}`, or other cross-references that require 3+ passes.
- **Set `latex-auto-install: false`** in `_quarto.yml` for established projects where packages are already installed.
- **Prefer `documentclass: article`** over KOMA-Script classes (`scrartcl`, `scrreprt`, `scrbook`) unless KOMA features are specifically needed. KOMA classes cause Quarto to default to lualatex, which is 2-3x slower.
- When using pdflatex with content that contains Unicode characters (e.g., minus sign U+2212), add `\DeclareUnicodeCharacter{2212}{$-$}` to `include-in-header`.

## HTML Rendering

- **Do not set `embed-resources: true`** by default. It base64-encodes every image into the HTML, inflating file size and slowing renders. Only enable it when the HTML must be shared as a standalone file (e.g., emailed without accompanying assets).

## Images

- PNG images at ~80-90 KB each are fine. For documents with 20+ images, consider whether all need to be inline or whether some can be in an appendix.
- Use `{width=80%}` or similar constraints to prevent oversized figures.

## Project Config

- Define shared settings in `_quarto.yml` (theme, TOC, number-sections) to avoid duplication across documents.
- Keep format-specific overrides (fig-pos, geometry, documentclass) in individual `.qmd` frontmatter.

