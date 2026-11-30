resource "contentful_space_enablements" "chikachow" {
  space_id = local.space_id

  cross_space_links  = false
  space_templates    = false
  studio_experiences = false
  suggest_concepts   = false
}
