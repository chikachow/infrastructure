resource "contentful_tag" "abcdef" {
  environment_id = local.environment_id
  name           = "abcdef"
  space_id       = local.space_id
  tag_id         = "abcdef"
  visibility     = "public"
}
