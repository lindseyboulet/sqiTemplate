get_cfg <- function(key, default = NULL) {
  if (requireNamespace("config", quietly = TRUE)) {
    cfg <- config::get(file = app_sys("golem-config.yml"))
    if (!is.null(cfg[[key]])) return(cfg[[key]])
  }
  default
}
