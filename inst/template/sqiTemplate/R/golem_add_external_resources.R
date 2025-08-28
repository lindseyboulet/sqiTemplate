' Add external Resources to the Application
#'
#' This function is internally used to add external
#' resources inside the Shiny application.
#'
#' @import shiny
#' @importFrom golem add_resource_path activate_js favicon bundle_resources
#' @noRd
#' @export
golem_add_external_resources <- function(){
  add_resource_path(
    'www', app_sys('www')
  )
  
  tags$head(
    favicon(),  # Optional: favicon.ico inside www/
    bundle_resources(
      path = app_sys('www'),
      app_title = 'sqiTemplate'  # Can be dynamic if desired
    )
    # You can also include additional stylesheets/scripts here
  )
}
