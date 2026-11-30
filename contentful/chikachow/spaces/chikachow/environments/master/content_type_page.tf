resource "contentful_content_type" "page" {
  space_id        = local.space_id
  environment_id  = local.environment_id
  content_type_id = "page"

  name          = "Page"
  description   = ""
  display_field = "title"

  fields = [
    {
      id   = "title"
      name = "Title"
      type = "Symbol"

      required  = true
      localized = false

      default_value = jsonencode({
        en-AU = "title"
      })
    },
    {
      id   = "slug"
      name = "Slug"
      type = "Symbol"

      required  = true
      localized = false

      validations = [
        jsonencode({ unique = true }),
      ]
    },
    {
      id        = "author"
      name      = "Author"
      type      = "Link"
      link_type = "Entry"

      required  = false
      localized = false

      validations = [
        jsonencode({
          linkContentType = [
            "author",
          ]
        }),
      ]
    },
    {
      id   = "body"
      name = "Body"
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
            "asset-hyperlink",
            "embedded-entry-inline",
            "entry-hyperlink",
            "hyperlink",
          ]
          message = "Only heading 1, heading 2, heading 3, heading 4, heading 5, heading 6, ordered list, unordered list, horizontal rule, quote, block entry, asset, table, link to asset, inline entry, link to entry, and link to Url nodes are allowed"
        }),
        jsonencode({ nodes = {} }),
      ]
    },
  ]
}

resource "contentful_editor_interface" "page" {
  space_id        = local.space_id
  environment_id  = local.environment_id
  content_type_id = contentful_content_type.page.content_type_id

  controls = [
    {
      field_id = "title"

      widget_namespace = "builtin"
      widget_id        = "singleLine"
    },
    {
      field_id = "slug"

      widget_namespace = "builtin"
      widget_id        = "slugEditor"
    },
    {
      field_id = "author"

      widget_namespace = "builtin"
      widget_id        = "entryCardEditor"

      settings = jsonencode({
        showCreateEntityAction = false
        showLinkEntityAction   = true
      })
    },
    {
      field_id = "body"

      widget_namespace = "builtin"
      widget_id        = "richTextEditor"
    },
  ]

  editor_layout = [
    {
      group = {
        group_id = "content"
        name     = "Content"

        items = [
          {
            group = {
              group_id = "meta"
              name     = "Meta"

              items = [
                {
                  field = {
                    field_id = "title"
                  }
                },
                {
                  field = {
                    field_id = "slug"
                  }
                },
              ]
            }
          },
          {
            field = {
              field_id = "author"
            }
          },
          {
            field = {
              field_id = "body"
            }
          },
        ]
      }
    },
  ]
  group_controls = [
    {
      group_id = "content"

      widget_namespace = "builtin"
      widget_id        = "topLevelTab"
    },
    {
      group_id = "meta"

      widget_namespace = "builtin"
      widget_id        = "fieldset"

      settings = jsonencode({
        collapsedByDefault = false
        helpText           = ""
      })
    },
  ]
}
