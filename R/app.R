#' Interactive interface
#'
#' Launches a Shiny application with the catalogue and a section for AI use in
#' research, which uses the AIRes package. If AIRes is not installed, the
#' section says how to install it, so the packages stay independent of the
#' interface.
#'
#' Nothing is sent anywhere. Uploaded files stay in a temporary directory of
#' the R session.
#'
#' @param ... Passed to [shiny::shinyApp()] (for example `options =
#'   list(port = 8080)`).
#' @return A Shiny app object; printing it launches the app.
#' @export
#' @examples
#' if (interactive() && requireNamespace("shiny", quietly = TRUE)) {
#'   ms_app()
#' }
ms_app <- function(...) {
  if (!requireNamespace("shiny", quietly = TRUE)) {
    stop("ms_app() needs the shiny package: install.packages(\"shiny\").", call. = FALSE)
  }
  shiny::shinyApp(app_ui(), app_server, ...)
}

app_modules <- function() {
  list(
    list(id = "ai", title = "AI in research", menu = "Research integrity", pkg = "AIRes",
         ui = ai_ui, server = ai_server)
  )
}

has_pkg <- function(pkg) requireNamespace(pkg, quietly = TRUE)

# Called by name so that the interface never makes the packages hard
# dependencies of metascience.
fn <- function(pkg, name) getExportedValue(pkg, name)

app_ui <- function() {
  css <- paste(readLines(system.file("design", "metascience.css", package = "metascience"), warn = FALSE),
               collapse = "\n")
  mods <- app_modules()
  menus <- unique(vapply(mods, `[[`, "", "menu"))
  tabs <- lapply(menus, function(m) {
    items <- Filter(function(x) x$menu == m, mods)
    panels <- lapply(items, function(x) shiny::tabPanel(x$title, value = x$id, module_ui(x)))
    do.call(shiny::navbarMenu, c(list(m), panels))
  })
  page <- do.call(shiny::navbarPage, c(
    list(title = "Metascience", id = "nav", windowTitle = "Metascience",
         header = shiny::tags$head(shiny::tags$style(shiny::HTML(css)), shiny::tags$style(shiny::HTML(app_css)))),
    list(shiny::tabPanel("Catalogue", value = "catalogue", catalogue_ui("catalogue"))),
    tabs
  ))
  page
}

app_css <- "
.navbar { background: var(--ms-surface); border-bottom: 1px solid var(--ms-line); }
.container-fluid { max-width: 1180px; }
.ms-panel { background: var(--ms-surface); border: 1px solid var(--ms-line); border-radius: var(--ms-radius); padding: 1rem; margin-bottom: 1rem; }
.ms-panel h3 { margin-top: 0; }
.ms-panel table { font-size: .88rem; }
"

module_ui <- function(m) {
  if (!has_pkg(m$pkg)) return(missing_ui(m$pkg))
  m$ui(m$id)
}

missing_ui <- function(pkg) {
  shiny::div(class = "ms-note",
             shiny::p(shiny::strong(pkg), " is not installed, so this section is not available."),
             shiny::tags$pre(sprintf("install.packages(\"%s\")", pkg)))
}

app_server <- function(input, output, session) {
  catalogue_server("catalogue")
  for (m in app_modules()) if (has_pkg(m$pkg)) m$server(m$id)
}

panel <- function(title, ...) shiny::div(class = "ms-panel", shiny::h3(title), ...)

# Catalogue ---------------------------------------------------------------

catalogue_ui <- function(id) {
  ns <- shiny::NS(id)
  shiny::tagList(
    shiny::p(class = "ms-lede", "Independent tools that study research. Each states how mature it is; ",
             "a prototype works for documented cases but is not a finished product."),
    panel("Tools", shiny::div(class = "ms-scroll", shiny::tableOutput(ns("catalogue")))),
    panel("Installed in this R session", shiny::tableOutput(ns("status")))
  )
}

catalogue_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    cat_ <- ms_catalogue()
    output$catalogue <- shiny::renderTable(cat_[, c("name", "domain", "maturity", "cran", "role")])
    output$status <- shiny::renderTable(ms_status()[, c("r_package", "maturity", "installed", "version")])
  })
}

# AIRes -------------------------------------------------------------

ai_ui <- function(id) {
  ns <- shiny::NS(id)
  shiny::tabsetPanel(
    shiny::tabPanel("Disclosures in articles", shiny::sidebarLayout(
      shiny::sidebarPanel(
        shiny::textAreaInput(ns("text"), "Article text", rows = 8,
                             placeholder = "Paste the full text, or upload a CSV with columns id and text."),
        shiny::fileInput(ns("csv"), "Or a CSV (id, text)", accept = ".csv"),
        shiny::actionButton(ns("detect"), "Detect disclosures", class = "btn-primary"),
        shiny::p(shiny::tags$small("Declared use only. The tool never infers AI authorship; ",
                                   "no disclosure found is not hidden use."))
      ),
      shiny::mainPanel(panel("Results", shiny::div(class = "ms-scroll", shiny::tableOutput(ns("disclosures")))),
                       panel("Summary", shiny::tableOutput(ns("summary"))))
    )),
    shiny::tabPanel("AI policies", shiny::sidebarLayout(
      shiny::sidebarPanel(
        shiny::fileInput(ns("policies"), "CSV of policies (id, text)", accept = ".csv"),
        shiny::textAreaInput(ns("policy"), "Or paste one policy", rows = 8),
        shiny::actionButton(ns("code"), "Code policies", class = "btn-primary"),
        shiny::p(shiny::tags$small("not_stated means the text does not address it, not that it is allowed or forbidden."))
      ),
      shiny::mainPanel(panel("Comparison", shiny::div(class = "ms-scroll", shiny::tableOutput(ns("comparison")))))
    ))
  )
}

ai_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    texts <- function(file, text) {
      if (!is.null(file)) {
        d <- utils::read.csv(file$datapath, stringsAsFactors = FALSE)
        shiny::validate(shiny::need(all(c("id", "text") %in% names(d)), "The CSV needs columns id and text."))
        return(d)
      }
      shiny::validate(shiny::need(nzchar(trimws(text)), "Paste a text or upload a CSV."))
      data.frame(id = "pasted", text = text, stringsAsFactors = FALSE)
    }
    detections <- shiny::eventReactive(input$detect, {
      d <- texts(input$csv, input$text)
      fn("AIRes", "air_detect_disclosure")(d$text, id = d$id)
    })
    output$disclosures <- shiny::renderTable(detections()[, c("id", "disclosure_statement", "use_declared",
                                                              "non_use_declared", "oversight_stated", "tools",
                                                              "purposes", "evidence")], na = "")
    output$summary <- shiny::renderTable(fn("AIRes", "air_summarise")(detections()), na = "")
    output$comparison <- shiny::renderTable({
      shiny::req(input$code)
      d <- shiny::isolate(texts(input$policies, input$policy))
      fn("AIRes", "air_compare_policies")(fn("AIRes", "air_code_policy")(d$text, id = d$id))
    })
  })
}
