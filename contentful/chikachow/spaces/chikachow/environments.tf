resource "contentful_environment" "master" {
  space_id       = local.space_id
  environment_id = "master"

  name = "master"
}

resource "contentful_environment" "test" {
  space_id       = local.space_id
  environment_id = "test"

  name = "test"
}
