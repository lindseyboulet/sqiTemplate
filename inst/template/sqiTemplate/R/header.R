header <- function() {
	dashboardHeader(
		title = tagList(
			span(class = 'logo-lg',a("",style="color:white !important")),
			a(style = "margin: -15px")
		),
		controlbarIcon = "gear"
	)
}
