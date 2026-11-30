resource "contentful_locale" "en_au" {
  space_id       = local.space_id
  environment_id = local.environment_id

  code = "en-AU"
  name = "English (Australia)"
}

resource "contentful_locale" "en_ca" {
  space_id       = local.space_id
  environment_id = local.environment_id

  code = "en-CA"
  name = "English (Canada)"

  fallback_code = contentful_locale.en_au.code
  optional      = true
}
