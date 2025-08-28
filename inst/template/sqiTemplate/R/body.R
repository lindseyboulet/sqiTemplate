body <- function() {
  dashboardBody(
    useShinyjs(),
    theme_dashboard(),
    # (optional) keep the datepicker fix
    tags$head(tags$style(HTML("
      .datepicker-dropdown { z-index: 3000 !important; }
      .daterangepicker     { z-index: 3000 !important; }
    ")))
  )
}