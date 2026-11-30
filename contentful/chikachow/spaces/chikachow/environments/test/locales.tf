resource "contentful_locale" "en_au" {
  code           = "en-AU"
  environment_id = local.environment_id
  name           = "English (Australia)"
  space_id       = local.space_id
}
