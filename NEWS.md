# metascience (development version)

* `ms_app()` and `ms_status()` look for AIRes by the name it has on CRAN. They
  looked for `aiinresearch`, its former name, so that its section was never
  available. `ms_harmonise_status()` accepts both names.
* The catalogue shows what is on CRAN (AIRes and metascience) and no longer links
  to repositories that do not exist.

* `ms_catalogue()` has a new column, `available`: whether the tool is on CRAN or
  has a public repository. The app and the website list the other tools apart.
* `ms_app()` leaves out the sections whose package is neither installed nor
  public, instead of showing a section nobody could use.

# metascience 0.1.0

* `ms_app()`: Shiny interfaces with a module per ecosystem tool.
* Design system in `inst/design/` (tokens with light and dark themes, logo)
  and a portal built from the catalogue (`site/build.R`).

* First release: ecosystem catalogue (`ms_catalogue()`, `ms_status()`),
  persistent identifiers (`ms_doi()`, `ms_orcid()`, `ms_ror()`,
  `ms_identify()`), shared vocabularies and status harmonisation
  (`ms_vocabulary()`, `ms_harmonise_status()`) and provenance manifests
  (`ms_manifest()`).
