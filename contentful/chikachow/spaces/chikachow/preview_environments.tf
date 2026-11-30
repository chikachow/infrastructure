resource "contentful_preview_environment" "demo" {
  content_type_configurations = {
    author = {
      url = "https://example.org/{env_id}/{entry.sys.id}"
    }
    metadatatest = {
      url = "https://example.org/{env_id}/metadata/{entry.sys.id}"
    }
    page = {
      url = "https://example.org/{env_id}/{entry.sys.id}"
    }
  }
  description            = "hi"
  name                   = "demo"
  preview_environment_id = "033PePcUPIajfKBCTyDJHG"
  space_id               = local.space_id
}
