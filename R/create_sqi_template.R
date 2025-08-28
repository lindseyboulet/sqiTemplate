#' @export
create_sqi_dashboard <- function(path, package_name = basename(path)) {
  if (!"sqiTemplate" %in% .packages()) {
    library(sqiTemplate)
  }
  
  template_path <- system.file("template", "sqiTemplate", package = "sqiTemplate")
  if (template_path == "") stop("Template path not found in package.")
  
  # Copy template to new path
  fs::dir_copy(template_path, path)
  
  # Helper to replace placeholders in file
  replace_placeholder <- function(file_path, pattern, replacement) {
    if (file.exists(file_path)) {
      lines <- readLines(file_path, warn = FALSE)
      lines <- gsub(pattern, replacement, lines)
      writeLines(lines, file_path)
    }
  }
  
  # === Fix 1: Set DESCRIPTION$Package ===
  desc_file <- file.path(path, "DESCRIPTION")
  replace_placeholder(desc_file, "\\{\\{PACKAGE_NAME\\}\\}", package_name)
  replace_placeholder(desc_file, "^Package:.*", paste0("Package: ", package_name))
  
  # === Fix 2: Update run_app line in app.R ===
  app_file <- file.path(path, "app.R")
  replace_placeholder(app_file, "\\{\\{shinyexample\\}\\}", package_name)
  replace_placeholder(app_file, "shinyexample::run_app\\(\\)", paste0(package_name, "::run_app()"))
  
  # app_config patch (still needed if you use app_sys())
  app_config <- file.path(path, "R", "app_config.R")
  replace_placeholder(app_config, "\\{\\{PACKAGE_NAME\\}\\}", package_name)
  
  # golem-config.yml (optional)
  golem_config <- file.path(path, "inst", "golem-config.yml")
  replace_placeholder(golem_config, "^golem_name:.*", paste0("golem_name: ", package_name))
  
  # Rename Rproj
  proj_file <- file.path(path, "projTemplate.Rproj")
  if (file.exists(proj_file)) {
    file.rename(proj_file, file.path(path, paste0(package_name, ".Rproj")))
  }
  # Manually copy the .Rprofile file
  rprof_src <- system.file("template", "sqiTemplate", ".Rprofile", package = "sqiTemplate")
  rprof_dst <- file.path(path, ".Rprofile")
  if (file.exists(rprof_src)) {
    file.copy(rprof_src, rprof_dst, overwrite = TRUE)
  }
  
  
  cli::cli_alert_success("Created new dashboard at {.path {path}}")
  

}
