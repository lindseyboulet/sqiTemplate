header <- function() {
  title <- get_cfg("dashboard_title", "SQI Dashboard")
  
  dashboardHeader(
    title = tagList(
      span(class = "logo-lg",
           a(title, style = "color:white !important")
      ),
      a(style = "margin: -15px")
    ),
    controlbarIcon = "gear"
  )
}
