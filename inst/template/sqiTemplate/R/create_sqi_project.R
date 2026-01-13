  #' Create a new SQI dashboard project from the template
  #'
  #' @param path Project directory to create
  #' @param name Project name
  #' @param ... Unused (for RStudio template binding compatibility)
  #' @export
create_sqi_project <- function(path, package_name = "myDashboard") {
  template_path <- system.file("template", "sqiTemplate", package = "sqiTemplate")
  
  if (template_path == "") stop("Template path not found in package.")
  
  fs::dir_copy(template_path, path)
  
  # Optionally replace DESCRIPTION content with package_name
  desc_file <- file.path(path, "DESCRIPTION")
  if (file.exists(desc_file)) {
    desc <- readLines(desc_file)
    desc <- gsub("^Package:.*", paste0("Package: ", package_name), desc)
    writeLines(desc, desc_file)
  }
  
  cli::cli_alert_success("Created new dashboard at {.path {path}}")
}
