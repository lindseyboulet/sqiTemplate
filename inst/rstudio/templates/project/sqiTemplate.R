pkg <- "sqiTemplate"

if (!requireNamespace(pkg, quietly = TRUE)) {
  stop("Package 'sqiTemplate' must be installed.")
}

fn <- getExportedValue(pkg, "create_sqi_project")
fn(path = projectPath, name = projectName)
