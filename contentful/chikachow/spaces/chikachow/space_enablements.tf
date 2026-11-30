resource "contentful_space_enablements" "chikachow" {
  cross_space_links  = false
  space_id           = local.space_id
  space_templates    = false
  studio_experiences = false
  suggest_concepts   = false
}
