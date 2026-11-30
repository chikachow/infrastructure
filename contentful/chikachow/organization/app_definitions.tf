resource "contentful_app_definition" "foo" {
  locations = [
    {
      location = "app-config"
    },
  ]
  name            = "Foo"
  organization_id = local.organization_id
  parameters      = {}
  src             = "http://localhost"
}

resource "contentful_app_definition" "page_routing_research_local_diagnostic" {
  locations = [
    {
      location = "page"
      navigation_item = {
        name = "Routing research"
        path = "/"
      }
    },
  ]
  name            = "Page Routing Research (local diagnostic)"
  organization_id = local.organization_id
  parameters = {
    installation = [
      {
        id       = "appBaseUrlTemplate"
        name     = "Verified app root URL template"
        required = true
        type     = "Symbol"
      },
    ]
  }
  src = "http://localhost:5173/index.html"
}
