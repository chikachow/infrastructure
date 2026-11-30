resource "contentful_tag" "abcdef" {
  space_id       = local.space_id
  environment_id = local.environment_id
  tag_id         = "abcdef"

  name       = "abcdef"
  visibility = "public"
}
