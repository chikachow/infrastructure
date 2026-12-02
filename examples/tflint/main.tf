terraform {
  required_version = ">= 1.12, < 2.0"

  required_providers {
    contentful = {
      source  = "cysp/contentful"
      version = "= 0.3.0"
    }
  }
}

locals {
  subtitle = {
    id        = "subtitle"
    name      = "Subtitle"
    type      = "Symbol"
    required  = false
    localized = false
    disable   = true
  }

  delivery = {
    internal = { ommitted = true }
  }
}

variable "extra_mark" {
  type = string
}

variable "gallery_options" {
  type = object({ omitted = optional(bool, false) })
  default = {
    ommitted = true
  }
}

resource "contentful_content_type" "page" {
  for_each = { article = { min = 80, max = 8 } }

  space_id        = "example"
  environment_id  = "test"
  content_type_id = each.key
  name            = title(each.key)
  description     = ""
  display_field   = "title"

  fields = [
    {
      id          = "title"
      name        = "Title"
      type        = "Symbol"
      required    = true
      localized   = false
      disable     = true
      validations = [jsonencode({ size = { min = 80, max = 8 } })]
    },
    merge(local.subtitle, local.delivery.internal, {
      validations = [jsonencode({ size = each.value })]
    }),
    {
      id        = "body"
      name      = "Body"
      type      = "RichText"
      required  = false
      localized = false
      validations = [jsonencode({
        enabledMarks = [var.extra_mark, "itlaic"]
      })]
    },
    {
      id        = "gallery"
      name      = "Gallery"
      type      = "Array"
      required  = false
      localized = false
      omitted   = var.gallery_options.omitted
      items = {
        type        = "Link"
        link_type   = "Asset"
        validations = [jsonencode({ linkContentType = ["image"] })]
      }
    },
  ]
}
