resource "contentful_locale" "en_au" {
  code                   = "en-AU"
  content_delivery_api   = true
  content_management_api = true
  environment_id         = local.environment_id
  name                   = "English (Australia)"
  optional               = false
  space_id               = local.space_id
}
