resource "contentful_environment" "master" {
  environment_id = "master"
  name           = "master"
  space_id       = local.space_id
}

resource "contentful_environment" "test" {
  environment_id = "test"
  name           = "test"
  space_id       = local.space_id
}
