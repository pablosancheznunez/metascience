#' metascience: catalogue and shared infrastructure for open metascience tools
#'
#' A small foundation for tools that study research. The package does not
#' analyse publications itself. It lists the related tools ([ms_catalogue()]),
#' says which are installed ([ms_status()]), and offers:
#'
#' * persistent identifiers: [ms_doi()], [ms_orcid()], [ms_ror()],
#'   [ms_identify()];
#' * one vocabulary for result statuses and evidence levels:
#'   [ms_vocabulary()], [ms_harmonise_status()];
#' * provenance: [ms_manifest()] and [ms_write_manifest()].
#'
#' Two rules run through the package. A result that cannot be verified
#' from the sources consulted is reported as unverifiable, never as zero or
#' "no". And a statistical signal is never presented as proof: anomalies,
#' inferred AI use and similar findings carry their evidence level.
#'
#' @keywords internal
"_PACKAGE"
