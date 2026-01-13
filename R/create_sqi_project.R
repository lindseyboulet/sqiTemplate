#' Create a new SQI dashboard project from the template
#' @export
create_sqi_project <- function(path, name = basename(path), ...) {
  if (!dir.exists(path)) dir.create(path, recursive = TRUE)
  
  src <- system.file("template", "sqiTemplate", package = "sqiTemplate")
  if (src == "") stop("Template skeleton not found in installed package.")
  
  files <- list.files(src, full.names = TRUE, all.files = TRUE, no.. = TRUE)
  ok <- file.copy(files, to = path, recursive = TRUE)
  if (!all(ok)) warning("Some files failed to copy.")
  
  # ---- helpers ----
  pretty_title <- function(x) {
    x <- gsub("([a-z])([A-Z])", "\\1 \\2", x)  # camelCase -> words
    x <- gsub("[_\\-]+", " ", x)               # snake/kebab -> spaces
    x <- gsub("\\s+", " ", x)
    tools::toTitleCase(trimws(x))
  }
  
  dash_title <- pretty_title(name)
  
  # ---- Replace placeholders in text files ----
  target_files <- list.files(path, recursive = TRUE, full.names = TRUE, all.files = TRUE)
  target_files <- target_files[!dir.exists(target_files)]
  
  skip_ext <- c("png","jpg","jpeg","gif","ico","pdf","rds","xlsx","zip","gz","ds_store")
  is_binaryish <- function(p) {
    ext <- tolower(tools::file_ext(p))
    ext %in% skip_ext
  }
  
  for (f in target_files[!vapply(target_files, is_binaryish, logical(1))]) {
    txt <- readLines(f, warn = FALSE)
    changed <- FALSE
    
    if (any(grepl("\\{\\{PACKAGE_NAME\\}\\}", txt))) {
      txt <- gsub("\\{\\{PACKAGE_NAME\\}\\}", name, txt)
      changed <- TRUE
    }
    
    if (any(grepl("\\{\\{DASHBOARD_TITLE\\}\\}", txt))) {
      txt <- gsub("\\{\\{DASHBOARD_TITLE\\}\\}", dash_title, txt)
      changed <- TRUE
    }
    
    if (changed) writeLines(txt, f)
  }
  
  # ---- Make the created project a valid golem package name ----
  # This fixes the error: DESCRIPTION vs app_sys() mismatch
  if (requireNamespace("golem", quietly = TRUE)) {
    
    # Run in the created project directory (prevents golem writing elsewhere)
    old_wd <- getwd()
    on.exit(setwd(old_wd), add = TRUE)
    setwd(path)
    
    # Only do this if the skeleton actually has golem files
    if (file.exists(file.path("inst", "golem-config.yml")) &&
        file.exists(file.path("R", "app_config.R")) &&
        file.exists("DESCRIPTION")) {
      
      golem::set_golem_name(name)
      
    } else {
      warning(
        "Created project is missing expected golem files (inst/golem-config.yml, R/app_config.R, DESCRIPTION). ",
        "Skipping golem::set_golem_name()."
      )
    }
    
  } else {
    warning("Package 'golem' not available; cannot run golem::set_golem_name() in the new project.")
  }
  
  
  if (interactive() && requireNamespace("rstudioapi", quietly = TRUE)) {
    dev_file <- file.path(path, "dev", "01_dev.R")
    if (file.exists(dev_file)) {
      # Give RStudio a moment to finish opening the new project
      later::later(function() {
        rstudioapi::navigateToFile(dev_file)
      }, delay = 0.5)
    }
  }
  
  
  invisible(TRUE)
}
