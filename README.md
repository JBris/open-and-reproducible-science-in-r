# Open and Reproducible Science in R

[![R](https://img.shields.io/badge/R-4.4.1-blue)](https://www.r-project.org/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24342489.svg)](https://doi.org/10.5281/zenodo.24342489)
[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/JBris/open-and-reproducible-science-in-r/HEAD?urlpath=rstudio)
[![Build RStudio](https://github.com/JBris/open-and-reproducible-science-in-r/actions/workflows/build-rstudio.yaml/badge.svg?branch=main)](https://github.com/JBris/open-and-reproducible-science-in-r/actions/workflows/build-rstudio.yaml)

[**Documentation**](https://jbris.github.io/open-and-reproducible-science-in-r/)
| [**Changelog**](https://jbris.github.io/open-and-reproducible-science-in-r/CHANGELOG.html)
| [**Releases**](https://github.com/JBris/open-and-reproducible-science-in-r/releases)
| [**Docker configuration**](docker-compose.yaml)
| [**Open RStudio on MyBinder**](https://mybinder.org/v2/gh/JBris/open-and-reproducible-science-in-r/HEAD?urlpath=rstudio)
| [**Citation**](CITATION.cff)

*A practical workshop on building open and reproducible research workflows with R and open-source tools.*

## Table of contents

- [Open and Reproducible Science in R](#open-and-reproducible-science-in-r)
  - [Table of contents](#table-of-contents)
  - [Introduction](#introduction)
  - [Workshop](#workshop)
    - [Research objects and responsible sharing](#research-objects-and-responsible-sharing)
  - [Related workflows and resources](#related-workflows-and-resources)
    - [Reproducible research workflows](#reproducible-research-workflows)
    - [Educational resources](#educational-resources)
  - [Usage with Docker](#usage-with-docker)
  - [Usage with Binder](#usage-with-binder)
    - [Prepare the versioning demonstration](#prepare-the-versioning-demonstration)
  - [Render the book](#render-the-book)
  - [Coordinators](#coordinators)
  - [Announcements](#announcements)
  - [Communication](#communication)
  - [Contributions and support](#contributions-and-support)
  - [Citation](#citation)
  - [License](#license)

## Introduction

Open and reproducible science helps research be understood, evaluated, reused,
and extended by others. This 90-minute workshop follows one prepared R
project using `HealthWellbeing`, a teaching dataset of published
correlations between health and well-being. Participants see how the
dataset is documented and versioned, then complete and run a
correlation meta-analysis pipeline and render a report. They use `testthat`
to check the summary, then change an estimator to see which steps rebuild
and whether the results still match the reference. The aim is to
understand and experience an end-to-end reproducible research workflow,
not to master every package.

## Workshop

| Detail     | Information                                               |
| ---------- | --------------------------------------------------------- |
| Conference | AIMOS2026                                                 |
| When       | Wednesday, 09:00–10:30                                    |
| Where      | CO 119, Kelburn Campus, Victoria University of Wellington |
| Format     | Workshop                                                  |

Read the [workshop materials](https://jbris.github.io/open-and-reproducible-science-in-r/pages/1_introduction.html)
on the [workshop website](https://jbris.github.io/open-and-reproducible-science-in-r/).
Quarto is used to organise the website and reports, with sources in the
[pages directory](pages/).

Open the prepared MyBinder environment, verify the data, and prepare the
dataset versions before the session. The
[programme](https://jbris.github.io/open-and-reproducible-science-in-r/pages/1_introduction.html#intro-programme)
lists the timing and format of each segment.
[Preparation](pages/workshop/00_preparation.qmd)

| Tools                                                                                                           | Role in the core workflow                                                              |
| --------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| [Git](https://git-scm.com/) and [GitHub](https://github.com/)                                                   | Track changes, collaborate, and share code.                                            |
| [renv](https://rstudio.github.io/renv/), [Docker](https://www.docker.com/), and [Binder](https://mybinder.org/) | Record R dependencies, capture the computing environment, and provide it in a browser. |
| [dataspice](https://docs.ropensci.org/dataspice/) and [rfair](https://cran.r-project.org/package=rfair)         | Create structured metadata and assess what software can discover about a dataset.      |
| [pins](https://pins.rstudio.com/articles/pins.html) and [vetiver](https://vetiver.posit.co/)                    | Store data and model versions with provenance and retrieve a specific version.         |
| [targets](https://docs.ropensci.org/targets/)                                                                   | Organise the analysis and track what needs to be rebuilt.                              |
| [Quarto](https://quarto.org/)                                                                                   | Connect the methods, results, and provenance in a report.                              |
| [testthat](https://testthat.r-lib.org/) | Check the analysis summary against documented expectations. |
| GitHub releases and [Zenodo](https://zenodo.org/)                                                               | Release and archive each version, and cite all versions through one concept DOI.       |

By the end of the workshop, participants should be able to:

- Explain how the tools support different parts of a reproducible research workflow.
- Use FAIR principles to document variables, provenance, licensing, and access
  conditions, and interpret an automated assessment.
- Explain how `pins` and `vetiver` link results to specific data and model versions.
- Complete and run a `targets` pipeline and render a Quarto report from its outputs.
- Predict which targets rebuild after changing an analysis setting.
- Use `testthat` to check an analysis output against documented expectations.
- Identify the files and metadata needed for a citable release and archive.

The session combines 40 minutes of concepts and demonstrations, 42 minutes of
hands-on work, and 8 minutes of discussion. In a two-minute activity,
participants read the workshop's Git history. They then complete a
partially prepared pipeline and report in one prepared MyBinder environment,
so nothing is installed during the session. Some familiarity with R will help
participants follow the examples.

### Research objects and responsible sharing

A branch of the pipeline trains and pins a small regression with `vetiver`
using the same checked data as the meta-analysis. The report records its
model version.
[Data and model versioning](pages/workshop/04_versioning.qmd)

The supplementary exercises are for after the workshop.

- Generate synthetic study summaries with `synthpop` to test that a workflow
  runs. Verifying findings based on original observations requires access to
  those observations. Privacy claims need evidence about the mechanism and
  privacy accounting. [Synthetic data with synthpop](pages/workshop/10_synthetic_data.qmd)
- Render a preregistration protocol, run the planned meta-analysis and
  document departures from the plan. [Preregistration with prereg](pages/workshop/11_prereg.qmd)

## Related workflows and resources

This workshop complements several established frameworks and educational resources for open and reproducible research:

### Reproducible research workflows

- [WORCS: A Workflow for Open Reproducible Code in Science](https://github.com/cjvanlissa/worcs) — A structured workflow supporting open and reproducible research throughout the research lifecycle.
- [Reproducible Research in R: A Tutorial on How to Do the Same Thing More Than Once](https://doi.org/10.3390/psych3040053) — An integrated approach to computational reproducibility and preregistration as code using Git, Make, Docker and R Markdown.
- [rrtools: Tools for Writing Reproducible Research in R](https://github.com/benmarwick/rrtools) — Tools and templates for organising research projects as reproducible research compendia.
- [workflowr](https://github.com/workflowr/workflowr) — A framework for organising, verifying and sharing reproducible computational research.
- [SCIproj](https://github.com/saskiaotto/SCIproj) — A framework for creating scientific research compendia that support reproducibility and FAIR principles.

### Educational resources

- [The Turing Way](https://book.the-turing-way.org/) — A community-developed handbook for reproducible, ethical and collaborative data science.
- [Developing a Reproducible Workflow in R](https://robitalec.github.io/reproducible-workflows-workshop/) — A practical workshop on developing reproducible analytical pipelines using R functions, targets and renv.
- [Open Research Workflow](https://olivierraven.github.io/Open_Research_Workflow/) — A practical guide to reproducible research using R, Quarto, GitHub, renv and Zenodo.
- [CRAN Task View: Reproducible Research](https://cran.r-project.org/web/views/ReproducibleResearch.html) — A curated overview of tools supporting reproducible research in R.

This workshop places particular emphasis on integrating computational reproducibility, FAIR data practices, machine-readable metadata, data and model versioning, automated analytical pipelines, reproducible reporting and research archival through a unified statistical case study.

## Usage with Docker

Workshop participants can use [MyBinder](#usage-with-binder) from a browser.
Use this section if you want to run the workshop image locally with Docker.

The [Compose configuration](docker-compose.yaml) provides an RStudio service for
working with the workshop environment. Install Docker with the Docker Compose
plugin, then run the following commands in a terminal to use a published image:

```bash
git clone https://github.com/JBris/open-and-reproducible-science-in-r.git
cd open-and-reproducible-science-in-r

export APP_VERSION="$(cat VERSION)"
docker compose pull rstudio
docker compose up --no-build rstudio
```

The image matching [VERSION](VERSION) must be published to the GitHub Container
Registry before it can be pulled. Loading `APP_VERSION` explicitly selects the
Docker image tag recorded in the repository.

Open [RStudio at localhost:8787](http://localhost:8787) in your browser. Press
**Ctrl+C** in the terminal to stop the service.

The supplied configuration uses Rocker's `/init` startup, disables RStudio
authentication, and binds port 8787 to localhost for local workshop use.
The local repository is mounted at `/home/rstudio/open-reproducible-science-r`.
In RStudio, use **File → Open Project** to open
`open-and-reproducible-science-in-r.Rproj` from that directory before running the
lesson commands. Work saved in the project stays in your local checkout.

## Usage with Binder

[Open RStudio on MyBinder](https://mybinder.org/v2/gh/JBris/open-and-reproducible-science-in-r/HEAD?urlpath=rstudio)
and follow the [workshop preparation steps](https://jbris.github.io/open-and-reproducible-science-in-r/pages/workshop/00_preparation.html#choose-your-computing-environment).
Allow time to start the session and download your work before it ends.

Publishing a GitHub release starts the
[Build RStudio workflow](.github/workflows/build-rstudio.yaml). Once it
builds and pushes the local RStudio image, it calls
[Build Binder](.github/workflows/build-binder.yaml) from the same release
revision. That workflow publishes the image selected by the
[Binder entry point](binder/Dockerfile). Both jobs appear in the release's
Build RStudio run. You can also start either workflow manually to build
that image on its own.

The [FAIR lesson](pages/workshop/03_data_documentation.qmd) runs `rfair`
live. It assesses the upstream data URL, then supplies
`data/metadata/health-wellbeing/dataspice.json` through jsDelivr, pinned to a
Git commit that contains the displayed JSON-LD record.
`rfair` 0.2.0 reads a metadata endpoint only when it is served as JSON, and
GitHub's raw file links serve plain text. After publishing a change to the
record, update the commit in `metadata_url` and verify that the endpoint
serves the same record shown in the lesson. Before teaching, check that the
Binder image has the `rfair` version in `renv.lock`, and save both assessment
results in case a request times out during the session.

### Prepare the versioning demonstration

Before class, run this in the instructor's R session from the project root.

```r
source("pipelines/prepare_versioning_demo.R")
```

This prepares the two dataset pins, selects the full dataset, and builds
the model branch. The [versioning lesson](pages/workshop/04_versioning.qmd)
reads `outputs/health-wellbeing/predictive-model-version.txt` and opens
that pin in the same session. The hands-on pipeline lesson introduces
`targets` afterwards.

## Render the book

The Quarto project produces an HTML book website and one PDF containing all
configured chapters. Use R 4.4.1, [Quarto](https://quarto.org/docs/get-started/),
and a LaTeX distribution such as TinyTeX. From the repository root, run:

```bash
# Restore the workshop library before the first render and after lockfile changes.
Rscript -e 'renv::restore()'

# Install TinyTeX if a LaTeX distribution is not already available.
quarto install tinytex

# Build both configured formats.
quarto render --to all
```

The HTML home page is `_site/index.html`; the PDF is
`_site/open-and-reproducible-science-in-r.pdf`. The HTML navigation includes a
PDF download. To build a single format, use `quarto render --to html` or
`quarto render --to pdf`. Preview the HTML book with `quarto preview --to html`.

Code evaluation is disabled by default in `_quarto.yml`, but workshop R
example chunks explicitly enable it. Rendering uses the restored library,
runs the examples, and needs network access: the FAIR lesson runs `rfair`
against the upstream data URL and jsDelivr. The book uses the reference pipeline and writes its
generated analysis files under `outputs/health-wellbeing/book/`.
Participant commands use `workspace/` and `outputs/health-wellbeing/`.
From the project root, use `source("pipelines/recover_workshop.R")` to
select the full dataset, back up the working pipeline, and rebuild the
summary with the reference REML pipeline. Start or resume your report in the
[Quarto exercise](https://jbris.github.io/open-and-reproducible-science-in-r/pages/workshop/06_quarto.html#step-1-copy-and-render-the-template).
The standalone report renders from the project root and
locates the summary relative to that root.

## Coordinators

- **James Bristow**, Massey University — presenter and coordinator
  ([J.Bristow2@massey.ac.nz](mailto:J.Bristow2@massey.ac.nz)).
- **Hana Liang**, Bioeconomy Science Institute — co-author.

## Announcements

See the [workshop announcements](https://jbris.github.io/open-and-reproducible-science-in-r/ANNOUNCEMENTS.html)
for updates.

## Communication

- Use [GitHub Discussions](https://github.com/JBris/open-and-reproducible-science-in-r/discussions)
  for workshop questions and discussion.
- Use [GitHub Issues](https://github.com/JBris/open-and-reproducible-science-in-r/issues)
  for bug reports, documentation improvements, and feature requests.

## Contributions and support

Contributions to the workshop materials, examples, and documentation are welcome.
See the [contribution guidelines](https://jbris.github.io/open-and-reproducible-science-in-r/CONTRIBUTING.html),
[community code of conduct](https://jbris.github.io/open-and-reproducible-science-in-r/CODE_OF_CONDUCT.html), and
[AI-assisted development policy](https://jbris.github.io/open-and-reproducible-science-in-r/AI_POLICY.html).

Contributors using Codex or Claude Code can refer to the development setup for
[Codex](.codex/README.md) or [Claude Code](.claude/README.md)
and [project instructions](AGENTS.md) for repository skills, subagents, hooks,
and validation commands.

## Citation

If you use or adapt the workshop materials, please cite the workshop using the
metadata in [CITATION.cff](CITATION.cff).

## License

This workshop is published under the [MIT License](LICENSE).
