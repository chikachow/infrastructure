resource "contentful_tag" "test_abc" {
  space_id       = local.space_id
  environment_id = local.environment_id
  tag_id         = "testAbc"

  name       = "test: abc"
  visibility = "private"
}

resource "contentful_tag" "test_def" {
  space_id       = local.space_id
  environment_id = local.environment_id
  tag_id         = "testDef"

  name       = "test: def"
  visibility = "private"
}

resource "contentful_tag" "test_ghi" {
  space_id       = local.space_id
  environment_id = local.environment_id
  tag_id         = "testGhi"

  name       = "test: ghi"
  visibility = "private"
}
