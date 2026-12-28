# metascience <img src="man/figures/logo.svg" align="right" height="139" alt="metascience logo" />

Catalogue and shared infrastructure for a set of open, independent tools that study research: how it is produced and assessed, whether it is done and communicated responsibly, and whether it can be checked and reproduced.

Status: **prototype**, [on CRAN](https://CRAN.R-project.org/package=metascience) since November 2026. Website: <https://pablosancheznunez.com/metascience/>

## The ecosystem

| Domain | Tool | What it does | Maturity | CRAN |
| --- | --- | --- | --- | --- |
| Integrity and governance | [AIRes](https://github.com/pablosancheznunez/AIRes) | Declared AI use in articles and AI policies; never infers AI authorship | prototype | [published](https://CRAN.R-project.org/package=AIRes) |
| Reproducibility and quality | [REPRO2IMPACT](https://github.com/pablosancheznunez/repro2impact) | Reproducibility indicators and impact: research project | prototype | – |
| Infrastructure | metascience | This package | prototype | [published](https://CRAN.R-project.org/package=metascience) |

### Without a public version

Listed for reference: these tools are not on CRAN and have no public repository.

| Domain | Tool | What it does | Maturity |
| --- | --- | --- | --- |
| Science of science | OpenResearchMetrics | Open science indicators, each on its own, no composite score; web tool and R package | web: implemented · R: prototype |
| Science of science | narrativecv | Narrative CV sections (R4RI, CVA) mapped to evidence in open infrastructures | implemented |
| Science of science | academiccareer | Descriptive career profiles: timelines, contributions, transitions | implemented |
| Integrity and governance | aitrail | Document, verify and disclose AI use in research | implemented |
| Integrity and governance | scicomm | Fidelity and audience fit in science communication | implemented |
| Integrity and governance | FoSci | Forensic scientometrics and paper mills: signals, never accusations | prototype |
| Reproducibility and quality | reproimage | Integrity and provenance checks for scientific images | implemented |
| Reproducibility and quality | researchreproducibility | Reproducibility audits of projects and articles | prototype |

The same catalogue from R:

```r
install.packages("metascience")

library(metascience)
ms_catalogue()          # every tool, its domain, maturity and CRAN status
ms_status()             # which ecosystem packages are installed
```

## Portal and interfaces

- **Portal**: `site/build.R` builds a static page from the catalogue; the Pages workflow publishes it on every change.
- **Interfaces**: one Shiny app with a section per tool. Sections whose package is neither installed nor public are left out:

```r
install.packages("shiny")
metascience::ms_app()
```

Sections: open science indicators (openresearchmetrics), forensic scientometrics and paper mill screening (FoSci), AI disclosures and AI policies (AIRes), readability (scicomm), project audits and article transparency (researchreproducibility). Uploaded files stay in the R session's temporary folder.

## Shared foundation

```r
ms_orcid("https://orcid.org/0000-0002-1825-0097")   # validated, normalised
ms_doi("https://doi.org/10.5281/ZENODO.23881633")
ms_ror("https://ror.org/03ths8210")
ms_identify(c("10.5281/zenodo.23881631", "0000-0002-1825-0097"))

ms_vocabulary("evidence_level")      # signal < pattern < documentary < established
ms_harmonise_status(c("found", "source_unavailable"), tool = "narrativecv")
#> "reported" "unverifiable"         # never read as "no"

m <- ms_manifest(sources = report$sources_consulted,
                 methods = c("oa-publications-share" = "1.0.0"))
ms_write_manifest(m, "manifest.json")
```

## Documents

- [Phase 0 audit](docs/AUDIT.md): what exists, what is reused, what is frozen.
- [Architecture and roadmap](docs/ARCHITECTURE.md), with the status of every deliverable.
- [Development standards](docs/STANDARDS.md) and the [CI template](templates/ci-r-package.yml).
- [Scientific governance](docs/GOVERNANCE.md): descriptive indicators, evidence levels, what automation may and may not change.
- [Architectural decisions](docs/DECISIONS.md).

## License

MIT. See [`CITATION.cff`](CITATION.cff) to cite. DOI: [10.32614/CRAN.package.metascience](https://doi.org/10.32614/CRAN.package.metascience).
