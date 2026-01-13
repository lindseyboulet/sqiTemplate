local({
  if (!interactive()) return(invisible(NULL))
  if (!requireNamespace("rstudioapi", quietly = TRUE)) return(invisible(NULL))
  if (!rstudioapi::isAvailable()) return(invisible(NULL))
  
  dev_file <- file.path(getwd(), "dev", "01_dev.R")
  if (!file.exists(dev_file)) return(invisible(NULL))
  
  # Only run once per project (so it won't keep stealing focus)
  marker <- file.path(getwd(), ".sqi_opened_dev")
  if (file.exists(marker)) return(invisible(NULL))
  file.create(marker)
  
  # Delay slightly so it happens AFTER RStudio opens DESCRIPTION
  if (requireNamespace("later", quietly = TRUE)) {
    later::later(function() rstudioapi::navigateToFile(dev_file), delay = 0.8)
  } else {
    # fallback: no dependency; less precise but works often enough
    Sys.sleep(0.8)
    rstudioapi::navigateToFile(dev_file)
  }
})
