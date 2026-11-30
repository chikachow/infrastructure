resource "contentful_content_type" "page" {
  content_type_id = "page"
  description     = ""
  display_field   = "title"
  environment_id  = local.environment_id
  fields = [
    {
      default_value = jsonencode({
        en-AU = "title"
      })
      disabled    = false
      id          = "title"
      localized   = false
      name        = "Title"
      omitted     = false
      required    = true
      type        = "Symbol"
      validations = []
    },
    {
      disabled  = false
      id        = "slug"
      localized = false
      name      = "Slug"
      omitted   = false
      required  = true
      type      = "Symbol"
      validations = [
        jsonencode({ unique = true }),
      ]
    },
    {
      disabled  = false
      id        = "author"
      link_type = "Entry"
      localized = false
      name      = "Author"
      omitted   = false
      required  = false
      type      = "Link"
      validations = [
        jsonencode({
          linkContentType = [
            "author",
          ]
        }),
      ]
    },
    {
      disabled  = false
      id        = "body"
      localized = false
      name      = "Body"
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
  name     = "Page"
  space_id = local.space_id
}

resource "contentful_editor_interface" "page" {
  content_type_id = contentful_content_type.page.content_type_id
  controls = [
    {
      field_id         = "title"
      widget_id        = "singleLine"
      widget_namespace = "builtin"
    },
    {
      field_id         = "slug"
      widget_id        = "slugEditor"
      widget_namespace = "builtin"
    },
    {
      field_id = "author"
      settings = jsonencode({
        showCreateEntityAction = false
        showLinkEntityAction   = true
      })
      widget_id        = "entryCardEditor"
      widget_namespace = "builtin"
    },
    {
      field_id         = "body"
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
            group = {
              group_id = "meta"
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
              name = "Meta"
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
      group_id = "meta"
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
