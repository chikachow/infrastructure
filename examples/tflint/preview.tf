resource "terraform_data" "editorial" {
  input = {
    preview_enabled = false
    word_count      = { min = 500, max = 100 }
  }
}

resource "contentful_content_type" "preview" {
  count = terraform_data.editorial.input.preview_enabled ? 1 : 0

  space_id        = "example"
  environment_id  = "test"
  content_type_id = "preview"
  name            = "Preview"
  description     = ""
  display_field   = "title"

  fields = [{
    id        = "title"
    name      = "Title"
    type      = "Symbol"
    required  = true
    localized = false
    # These bounds are reversed, though the current count produces no preview instance.
    validations = [jsonencode({ size = { min = 20, max = 10 } })]
  }]
}
