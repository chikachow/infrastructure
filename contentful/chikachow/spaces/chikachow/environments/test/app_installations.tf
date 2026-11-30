resource "contentful_app_installation" "page_routing_research_local_diagnostic" {
  app_definition_id = "2Q5LjxfqCrFjXKCncSERvj"
  environment_id    = local.environment_id
  marketplace       = []
  parameters = {
    appBaseUrlTemplate = jsonencode("https://app.contentful.com/spaces/{space}/environments/{environment}/apps/app_installations/{app}")
  }
  space_id = local.space_id
}
