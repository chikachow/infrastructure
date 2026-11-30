resource "contentful_app_installation" "page_routing_research_local_diagnostic" {
  space_id          = local.space_id
  environment_id    = local.environment_id
  app_definition_id = "2Q5LjxfqCrFjXKCncSERvj"

  parameters = {
    appBaseUrlTemplate = jsonencode("https://app.contentful.com/spaces/{space}/environments/{environment}/apps/app_installations/{app}")
  }
}
