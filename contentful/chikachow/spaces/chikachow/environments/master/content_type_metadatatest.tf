resource "contentful_content_type" "metadatatest" {
  content_type_id = "metadatatest"
  description     = "Content type for testing metadata fields"
  display_field   = "title"
  environment_id  = local.environment_id
  fields = [
    {
      default_value = jsonencode({
        en-AU = "Default Title"
      })
      disabled    = false
      id          = "title"
      localized   = true
      name        = "Title"
      omitted     = false
      required    = true
      type        = "Symbol"
      validations = []
    },
  ]
  metadata = {
    taxonomy = []
  }
  name     = "Metadata Test"
  space_id = local.space_id
}

resource "contentful_editor_interface" "metadatatest" {
  content_type_id = contentful_content_type.metadatatest.content_type_id
  controls = [
    {
      field_id         = "title"
      widget_id        = "singleLine"
      widget_namespace = "builtin"
    },
  ]
  environment_id = local.environment_id
  space_id       = local.space_id
}
