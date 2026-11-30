resource "contentful_locale" "en_au" {
  space_id       = local.space_id
  environment_id = local.environment_id

  code = "en-AU"
  name = "English (Australia)"
}
