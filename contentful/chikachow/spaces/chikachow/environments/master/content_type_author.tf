resource "contentful_content_type" "author" {
  space_id        = local.space_id
  environment_id  = local.environment_id
  content_type_id = "author"

  name          = "Author"
  description   = "An author of content"
  display_field = "name"

  fields = [
    {
      id   = "name"
      name = "Name"
      type = "Symbol"

      required  = true
      localized = false
    },
    {
      id        = "avatar"
      name      = "Avatar"
      type      = "Link"
      link_type = "Asset"

      required  = false
      localized = false
    },
    {
      id   = "blurb"
      name = "Blurb"
      type = "RichText"

      required  = false
      localized = false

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
}

resource "contentful_editor_interface" "author" {
  space_id        = local.space_id
  environment_id  = local.environment_id
  content_type_id = contentful_content_type.author.content_type_id

  controls = [
    {
      field_id = "name"

      widget_namespace = "builtin"
      widget_id        = "singleLine"
    },
    {
      field_id = "avatar"

      widget_namespace = "builtin"
      widget_id        = "assetLinkEditor"
    },
    {
      field_id = "blurb"

      widget_namespace = "builtin"
      widget_id        = "richTextEditor"
    },
  ]

  editor_layout = [
    {
      group = {
        group_id = "name"
        name     = "Name"

        items = [
          {
            field = {
              field_id = "name"
            }
          },
        ]
      }
    },
    {
      group = {
        group_id = "profile"
        name     = "Profile"

        items = [
          {
            group = {
              group_id = "profile_about"
              name     = "About"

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
            }
          },
        ]
      }
    },
  ]
  group_controls = [
    {
      group_id = "name"

      widget_namespace = "builtin"
      widget_id        = "topLevelTab"
    },
    {
      group_id = "profile"

      widget_namespace = "builtin"
      widget_id        = "topLevelTab"
    },
    {
      group_id = "profile_about"

      widget_namespace = "builtin"
      widget_id        = "fieldSet"
    },
  ]
}
