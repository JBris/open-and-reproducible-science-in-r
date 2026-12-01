---
name: quarto-workshop
description: Create or revise this workshop's Quarto book chapters, navigation, and HTML/PDF output.
---

# Quarto workshop development

Read `AGENTS.md`, `AI_POLICY.md`, `_quarto.yml`, and nearby lessons. Explain the
learning objective, prerequisites, and expected result clearly for participants.
Connect examples to open and reproducible science and verify new factual claims
and citations against appropriate sources.

- Keep `pages/` reusable across workshops. Event names, dates, and venues belong
  in `ANNOUNCEMENTS.md`.
- Root `ANNOUNCEMENTS.md`, `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`,
  `ACCESSIBILITY.md`, `SECURITY.md`, `AI_POLICY.md`, and `CHANGELOG.md` are
  website inputs. Update README/sidebar references when moving published
  documents. GitHub workflows and issue/PR templates keep their discovery paths
  under `.github/` and are not workshop pages.
- `book.chapters` defines the reading order; `index.qmd` is required. Keep the
  configured chapters available in both runtime image COPY lists. Preserve
  `_site/` output, the single-PDF filename, and its HTML download link.
- Check that referenced lessons exist. Keep chapter paths, headings, links, and
  figure references consistent. Link Markdown references with unique labels
  because PDF rendering combines chapters into one document.
- The dataspice and rfair, pins and vetiver, targets, and Quarto examples are
  implemented. The supplementary exercises cover synthetic data with synthpop
  and preregistration with prereg. Differential privacy remains future work.
- Preserve fenced code languages and Quarto cell options. Use examples compatible
  with the project's pinned environment; avoid hidden session state and installing
  packages inside lessons.
- The project sets `execute.eval: false`. Preserve that default unless execution
  is requested. Static rendering does not verify R results.
- Render changed lessons as HTML with `quarto render path/to/lesson.qmd --to html`
  when the toolchain is available. For shared book configuration changes, run
  `quarto render --to all`, inspect HTML navigation/downloads, and check the PDF.
  Check that generated local links resolve.
- For requested execution, inspect code and required data first and use the
  restored project environment. Report missing prerequisites and failures.
- Keep generated output and agent instructions out of the published site.

Summarise the teaching or navigation change, which output was checked, whether
R code actually ran, and any limitations. Disclose material AI assistance when
preparing a contribution; keep agent verification distinct from human review.
