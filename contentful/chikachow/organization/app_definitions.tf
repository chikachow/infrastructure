resource "contentful_app_definition" "foo" {
  organization_id = local.organization_id

  name = "Foo"
  src  = "http://localhost"

  locations = [
    {
      location = "app-config"
    },
  ]

  parameters = {}
}

resource "contentful_app_definition" "page_routing_research_local_diagnostic" {
  organization_id = local.organization_id

  name = "Page Routing Research (local diagnostic)"
  src  = "http://localhost:5173/index.html"

  locations = [
    {
      location = "page"
      navigation_item = {
        name = "Routing research"
        path = "/"
      }
    },
  ]

  parameters = {
    installation = [
      {
        id   = "appBaseUrlTemplate"
        name = "Verified app root URL template"
        type = "Symbol"

        required = true
      },
    ]
  }
}
