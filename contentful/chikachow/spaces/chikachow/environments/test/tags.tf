resource "contentful_tag" "test_abc" {
  environment_id = local.environment_id
  name           = "test: abc"
  space_id       = local.space_id
  tag_id         = "testAbc"
  visibility     = "private"
}

resource "contentful_tag" "test_def" {
  environment_id = local.environment_id
  name           = "test: def"
  space_id       = local.space_id
  tag_id         = "testDef"
  visibility     = "private"
}

resource "contentful_tag" "test_ghi" {
  environment_id = local.environment_id
  name           = "test: ghi"
  space_id       = local.space_id
  tag_id         = "testGhi"
  visibility     = "private"
}
