resource "contentful_locale" "en_au" {
  code           = "en-AU"
  environment_id = local.environment_id
  name           = "English (Australia)"
  space_id       = local.space_id
}

resource "contentful_locale" "en_ca" {
  code           = "en-CA"
  environment_id = local.environment_id
  fallback_code  = contentful_locale.en_au.code
  name           = "English (Canada)"
  optional       = true
  space_id       = local.space_id
}
