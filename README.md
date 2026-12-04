# Typst report template

Quantum Report template written in Typst.

## Setup

1. Install the [Typst compiler](https://typst.app/open-source/#download).
2. Install [uv](https://docs.astral.sh/uv/), then run `uv sync`.

Optional:
- [Fira Code](https://github.com/tonsky/FiraCode) — the default monospace/code font; also needed for the `folder`-lang box-drawing figures to render correctly.
- [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) VS Code extension. 

## Usage

The report is built from two pieces:

### Header (cover page)
`out/report-header.pdf` — replace or edit this PDF to change the cover page.
The build overlays it onto the body's leading placeholder page and does not
regenerate it.

> [!note]
> `src/report-header.docx` is retained as a legacy CADT layout reference; the
current build uses `out/report-header.pdf`.

### Body (everything else)
Entry point: `src/report.typ`. Chapters live under `src/chapters/`; add,
remove or reorder them by editing the `#include`s in `report.typ`.

### Configuration
`src/config.typ` is the place for
title, fonts, colors, spacing, and heading-numbering format.

**Important:** `config.header-page-count` must match the
`out/report-header.pdf` page count. `report.typ` derives its leading blank
pages from it, and `build.py` warns if the counts disagree.

The report chapters are project-specific drafts based on the supplied brief;
replace marked gaps with verified implementation and experiment evidence
before submission.

## Building

```sh
uv run build            # compile once -> report.pdf
uv run build --watch    # recompile on save
uv run build --strict   # enforce PDF/UA-1 accessibility conformance
uv run build --name X   # output to X.pdf instead of report.pdf
```

## Reuse checklist

- [ ] `src/config.typ` — title, fonts, colors, numbering format, `header-page-count`
- [ ] `out/report-header.pdf` — cover title, names, lecturer, and date
- [ ] `src/chapters/*.typ` — replace example content
- [ ] `src/references.bib` — replace citations
- [ ] `pyproject.toml` — project `name`/`description`
