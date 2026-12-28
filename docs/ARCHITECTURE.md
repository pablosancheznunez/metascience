# Architecture and roadmap

## Principles

1. **Packages are the engines.** Every analysis lives in an R package usable on its own. Web interfaces call packages; they never contain methods.
2. **Hub, not monolith.** `metascience` holds the catalogue and the small shared foundation. It never re-exports or wraps the tools, so a tool can be released, frozen or retired without touching the others.
3. **One method, one place.** A method is implemented once. When the web tool and the R package both need it (OpenResearchMetrics, narrativecv), one is the reference and the other is tested against the same recorded inputs and expected outputs.
4. **Simplest infrastructure that works.** Static sites on GitHub Pages, JSON/CSV files, GitHub Actions. No database, server or authentication until a requirement needs them (see ADR-0003).

## Layers

```
            metascience portal (static site: catalogue, docs, methods)
                     │ links / embeds
   ┌─────────────────┼──────────────────────────────┐
   web tools (static JS, run in the browser)   Shiny apps (Phase 4, per tool)
   ORM · narrative CV crosswalk                     │
                     │ same catalogues, same expected outputs
   ┌─────────────────┴──────────────────────────────┐
   R packages:  openresearchmetrics · narrativecv · academiccareer · aitrail
                scicomm · reproimage · FoSci · researchreproducibility · AIRes
                     │ depend on (new code only)
                metascience: catalogue · identifiers · vocabularies · manifest
                     │
   open sources: OpenAlex · Crossref · DataCite · ORCID · ROR · OpenAIRE · PubMed · Unpaywall
   ───────────────────────────────────────────────────────────────────
   CI in each repository
                                                               * planned
```

## Repository structure (decided)

| Repository | Status | Why |
| --- | --- | --- |
| `metascience` | public, on CRAN since 2026-11-23 | Catalogue, shared foundation, ecosystem docs and the portal source. |
| `AIRes` (formerly `aiinresearch`) | public, on CRAN since 2026-11-23 | Declared AI use in articles and AI policies. |
| `openresearchmetrics` | no public repository since 2026-12-24 | Same pattern as narrativecv and reproimage: web tool and R package side by side. |
| `narrative-cv-crosswalk`, `academiccareer`, `aitrail`, `scicomm`, `reproimage` | no public repository since 2026-12-24 | Separate tools, listed in the catalogue. |
| `FoSci` | no public repository since 2026-12-24 | Distinct methods, distinct ethical safeguards: its own package. Paper mills as a module inside. |
| `researchreproducibility` | no public repository since 2026-12-24 | Extracted from repro2impact's detectors. |

**Not created**, to avoid empty repositories (rule 13): `metascience-web` (the portal starts in `metascience/site` and moves out only if it grows a build of its own), `metascience-docs` (docs live here), `metascience-data` and `metascience-benchmarks` (cases live in each package's tests until at least two packages share one), `scicom` (scicomm fills it). A GitHub organisation is not needed while one person maintains everything; moving repositories later keeps redirects.

## Roadmap with status

| Phase | Deliverable | Status |
| --- | --- | --- |
| 0 | Audit and integration plan (`docs/AUDIT.md`) | Implemented |
| 1 | `metascience` package: catalogue, identifiers, vocabularies, manifest | Published on CRAN (0.1.0, 2026-11-23) |
| 1 | OpenResearchMetrics R package | Prototype: identical report to the web tool on the regression case |
| 1 | Standards, governance, ADRs | Implemented (documents) |
| 1 | CI for metascience | Implemented, runs on GitHub Actions |
| 1 | Portal foundation | Superseded by Phase 4 portal |
| 2 | FoSci with paper mills module | Prototype: 66 tests, R CMD check clean (1 expected NOTE); validated on simulated benchmark only |
| 2 | researchreproducibility | Prototype: 66 tests, R CMD check clean (1 expected NOTE); detectors identical to repro2impact 1.1.0 |
| 3 | AIRes: AI disclosures in articles and AI policies | Prototype, published on CRAN (0.1.0, 2026-11-23); synthetic validation only |
| 3 | Research assessment integration (shared vocabulary) | Started: `ms_harmonise_status()` |
| 4 | Portal built from the catalogue (`site/build.R`, GitHub Pages workflow) | Implemented, published at <https://pablosancheznunez.com/metascience/> |
| 4 | `ms_app()`: one Shiny app, modules for openresearchmetrics, FoSci, AIRes, scicomm, researchreproducibility | Prototype: module servers tested with shiny::testServer; runs locally, not deployed online |
| 4 | Design system (`inst/design/`: tokens, light/dark, logo) | Implemented |
| 5 | Ecosystem health report (weekly, all repositories) | Withdrawn on 2026-12-24 |
| 5 | Failure triage with optional Claude diagnosis | Withdrawn on 2026-12-24 |
| 5 | Draft pull requests for routine fixes | Withdrawn on 2026-12-24 |
| 6 | Software papers (JOSS/rOpenSci review), benchmarks, reports | Planned |
