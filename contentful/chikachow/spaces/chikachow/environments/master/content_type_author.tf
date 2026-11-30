resource "contentful_content_type" "author" {
  content_type_id = "author"
  description     = "An author of content"
  display_field   = "name"
  environment_id  = local.environment_id
  fields = [
    {
      disabled    = false
      id          = "name"
      localized   = false
      name        = "Name"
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
      name        = "Avatar"
      omitted     = false
      required    = false
      type        = "Link"
      validations = []
    },
    {
      disabled  = false
      id        = "blurb"
      localized = false
      name      = "Blurb"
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
        group_id = "name"
        items = [
          {
            field = {
              field_id = "name"
            }
          },
        ]
        name = "Name"
      }
    },
    {
      group = {
        group_id = "profile"
        items = [
          {
            group = {
              group_id = "profile_about"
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
              name = "About"
            }
          },
        ]
        name = "Profile"
      }
    },
  ]
  environment_id = local.environment_id
  group_controls = [
    {
      group_id         = "name"
      widget_id        = "topLevelTab"
      widget_namespace = "builtin"
    },
    {
      group_id         = "profile"
      widget_id        = "topLevelTab"
      widget_namespace = "builtin"
    },
    {
      group_id         = "profile_about"
      widget_id        = "fieldSet"
      widget_namespace = "builtin"
    },
  ]
  space_id = local.space_id
}
