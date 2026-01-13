body <- function() {
  title <- get_cfg("dashboard_title", "SQI Dashboard")
  
  dashboardBody(
    useShinyjs(),
    theme_dashboard(),
    tags$head(
      tags$title(title),
      tags$style(HTML("
        .datepicker-dropdown { z-index: 3000 !important; }
        .daterangepicker     { z-index: 3000 !important; }
      "))
    )
  )
}
