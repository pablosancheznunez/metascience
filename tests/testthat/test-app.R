skip_if_not_installed("shiny")

# Ecosystem packages are optional; their names are held in variables so that
# they never become declared dependencies of metascience.
needs <- function(pkg) if (!requireNamespace(pkg, quietly = TRUE)) skip(paste(pkg, "not installed"))

test_that("the app builds with whatever packages are installed", {
  app <- ms_app()
  expect_s3_class(app, "shiny.appobj")
  html <- as.character(app_ui())
  expect_match(html, "Catalogue")
  for (m in app_modules()) expect_match(html, m$title, fixed = TRUE)
})

test_that("missing packages get install instructions instead of a section", {
  html <- as.character(missing_ui("AIRes"))
  expect_match(html, "not installed")
  expect_match(html, "install.packages(\"AIRes\")", fixed = TRUE)
})

test_that("the catalogue module renders the catalogue", {
  shiny::testServer(catalogue_server, {
    expect_match(output$catalogue, "AIRes")
    expect_match(output$status, "metascience")
  })
})

test_that("the AI module detects disclosures and codes policies", {
  pkg <- "AIRes"
  needs(pkg)
  shiny::testServer(ai_server, {
    session$setInputs(text = "Declaration of AI use. We used ChatGPT to improve readability.", detect = 1)
    expect_match(output$disclosures, "ChatGPT")
    session$setInputs(policy = "AI tools cannot be listed as authors.", code = 1)
    expect_match(output$comparison, "ai_not_author")
  })
})
