resource "contentful_locale" "en_au" {
  code                   = "en-AU"
  content_delivery_api   = true
  content_management_api = true
  environment_id         = local.environment_id
  name                   = "English (Australia)"
  optional               = false
  space_id               = local.space_id
}

resource "contentful_locale" "en_ca" {
  code                   = "en-CA"
  content_delivery_api   = true
  content_management_api = true
  environment_id         = local.environment_id
  fallback_code          = contentful_locale.en_au.code
  name                   = "English (Canada)"
  optional               = true
  space_id               = local.space_id
}
