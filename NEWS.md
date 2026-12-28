# metascience (development version)

* `ms_app()` and `ms_status()` look for AIRes by the name it has on CRAN. They
  looked for `aiinresearch`, its former name, so that its section was never
  available. `ms_harmonise_status()` accepts both names.
* The catalogue lists only tools that can be obtained: AIRes, REPRO2IMPACT and
  this package. The tools without a public version were removed, together with
  their sections in `ms_app()` and their entries in `ms_status_mappings()`.
  `ms_outside_scope()` is kept and returns no rows.

# metascience 0.1.0

* `ms_app()`: Shiny interfaces with a module per ecosystem tool.
* Design system in `inst/design/` (tokens with light and dark themes, logo)
  and a portal built from the catalogue (`site/build.R`).

* First release: ecosystem catalogue (`ms_catalogue()`, `ms_status()`),
  persistent identifiers (`ms_doi()`, `ms_orcid()`, `ms_ror()`,
  `ms_identify()`), shared vocabularies and status harmonisation
  (`ms_vocabulary()`, `ms_harmonise_status()`) and provenance manifests
  (`ms_manifest()`).
