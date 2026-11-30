resource "contentful_content_type" "metadatatest" {
  space_id        = local.space_id
  environment_id  = local.environment_id
  content_type_id = "metadatatest"

  name          = "Metadata Test"
  description   = "Content type for testing metadata fields"
  display_field = "title"

  fields = [
    {
      id   = "title"
      name = "Title"
      type = "Symbol"

      required  = true
      localized = true

      default_value = jsonencode({
        en-AU = "Default Title"
      })
    },
  ]

  metadata = {
    taxonomy = []
  }
}

resource "contentful_editor_interface" "metadatatest" {
  space_id        = local.space_id
  environment_id  = local.environment_id
  content_type_id = contentful_content_type.metadatatest.content_type_id

  controls = [
    {
      field_id = "title"

      widget_namespace = "builtin"
      widget_id        = "singleLine"
    },
  ]
}
