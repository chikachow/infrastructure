resource "contentful_content_type" "author" {
  content_type_id = "author"
  description     = ""
  display_field   = "name"
  environment_id  = local.environment_id
  fields = [
    {
      disabled    = false
      id          = "name"
      localized   = true
      name        = "name"
      omitted     = false
      required    = true
      type        = "Symbol"
      validations = []
    },
    {
      disabled    = false
      id          = "avatar"
      link_type   = "Asset"
      localized   = false
      name        = "avatar"
      omitted     = false
      required    = false
      type        = "Link"
      validations = []
    },
    {
      disabled  = false
      id        = "blurb"
      localized = true
      name      = "blurb"
      omitted   = false
      required  = false
      type      = "RichText"
      validations = [
        jsonencode({
          enabledMarks = [
            "bold",
            "italic",
            "underline",
            "code",
            "superscript",
            "subscript",
            "strikethrough",
          ]
          message = "Only bold, italic, underline, code, superscript, subscript, and strikethrough marks are allowed"
        }),
        jsonencode({
          enabledNodeTypes = [
            "heading-1",
            "heading-2",
            "heading-3",
            "heading-4",
            "heading-5",
            "heading-6",
            "ordered-list",
            "unordered-list",
            "hr",
            "blockquote",
            "embedded-entry-block",
            "embedded-asset-block",
            "table",
            "hyperlink",
            "entry-hyperlink",
            "asset-hyperlink",
            "embedded-entry-inline",
          ]
          message = "Only heading 1, heading 2, heading 3, heading 4, heading 5, heading 6, ordered list, unordered list, horizontal rule, quote, block entry, asset, table, link to Url, link to entry, link to asset, and inline entry nodes are allowed"
        }),
        jsonencode({ nodes = {} }),
      ]
    },
  ]
  name     = "Author"
  space_id = local.space_id
}

resource "contentful_editor_interface" "author" {
  content_type_id = contentful_content_type.author.content_type_id
  controls = [
    {
      field_id         = "name"
      widget_id        = "singleLine"
      widget_namespace = "builtin"
    },
    {
      field_id         = "avatar"
      widget_id        = "assetLinkEditor"
      widget_namespace = "builtin"
    },
    {
      field_id         = "blurb"
      widget_id        = "richTextEditor"
      widget_namespace = "builtin"
    },
  ]
  editor_layout = [
    {
      group = {
        group_id = "content"
        items = [
          {
            field = {
              field_id = "name"
            }
          },
          {
            group = {
              group_id = "bio"
              items = [
                {
                  field = {
                    field_id = "avatar"
                  }
                },
                {
                  field = {
                    field_id = "blurb"
                  }
                },
              ]
              name = "Bio"
            }
          },
        ]
        name = "Content"
      }
    },
  ]
  environment_id = local.environment_id
  group_controls = [
    {
      group_id         = "content"
      widget_id        = "topLevelTab"
      widget_namespace = "builtin"
    },
    {
      group_id = "bio"
      settings = jsonencode({
        collapsedByDefault = false
        helpText           = ""
      })
      widget_id        = "fieldset"
      widget_namespace = "builtin"
    },
  ]
  space_id = local.space_id
}
