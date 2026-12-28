# metascience <img src="man/figures/logo.svg" align="right" height="139" alt="metascience logo" />

A small foundation for tools that study research. The package validates persistent identifiers, gives results and evidence a common vocabulary, writes provenance manifests and keeps a catalogue of the related tools. It does not analyse publications itself.

Status: **prototype**, [on CRAN](https://CRAN.R-project.org/package=metascience) since November 2026. Website: <https://pablosancheznunez.com/metascience/>

## Related tools

| Domain | Tool | What it does | Maturity | CRAN |
| --- | --- | --- | --- | --- |
| Integrity and governance | [AIRes](https://github.com/pablosancheznunez/AIRes) | Declared AI use in articles and AI policies; never infers AI authorship | prototype | [published](https://CRAN.R-project.org/package=AIRes) |
| Reproducibility and quality | [REPRO2IMPACT](https://github.com/pablosancheznunez/repro2impact) | Reproducibility indicators and impact: research project | prototype | – |
| Infrastructure | metascience | This package | prototype | [published](https://CRAN.R-project.org/package=metascience) |

The same catalogue from R:

```r
install.packages("metascience")

library(metascience)
ms_catalogue()          # every tool, its domain, maturity and CRAN status
ms_status()             # which of them are installed
```

## Website and interface

- **Website**: `site/build.R` builds a static page from the catalogue; the Pages workflow publishes it on every change.
- **Interface**: a Shiny app with the catalogue and a section for AI disclosures and AI policies, which uses [AIRes](https://CRAN.R-project.org/package=AIRes):

```r
install.packages(c("shiny", "AIRes"))
metascience::ms_app()
```

Uploaded files stay in the R session's temporary folder.

## Shared foundation

```r
ms_orcid("https://orcid.org/0000-0002-1825-0097")   # validated, normalised
ms_doi("https://doi.org/10.5281/ZENODO.23881633")
ms_ror("https://ror.org/03ths8210")
ms_identify(c("10.5281/zenodo.23881631", "0000-0002-1825-0097"))

ms_vocabulary("evidence_level")      # signal < pattern < documentary < established
ms_harmonise_status(c("stated", "unverifiable"), tool = "AIRes")
#> "reported" "unverifiable"         # never read as "no"

m <- ms_manifest(sources = list(list(source = "openalex", ok = TRUE, count = 25)),
                 methods = c("my-indicator" = "1.0.0"))
ms_write_manifest(m, "manifest.json")
```

## Principles

[Scientific governance](docs/GOVERNANCE.md): what a result, a signal and a declared use of AI can and cannot be read as.

## License

MIT. See [`CITATION.cff`](CITATION.cff) to cite. DOI: [10.32614/CRAN.package.metascience](https://doi.org/10.32614/CRAN.package.metascience).
