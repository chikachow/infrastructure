terraform {
  required_version = ">= 1.16, < 2.0"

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
    # The provider expects disabled and drops disable.
    disable = true
  }

  delivery = {
    # The provider drops ommitted, leaving omitted false.
    internal = { ommitted = true }
  }

  visibility_by_field = {
    title = { disabled = false }
  }

  visibility_by_mark = {
    # The output selects this row and its declared type drops disbaled.
    (var.extra_mark) = { disbaled = true }
  }

  field_options = {
    # The status row survives filtering and reversal. Its misspelled flag is discarded.
    status = { include = true, options = { disbaled = true } }
    body   = { include = var.extra_mark == "bold", options = { disabled = false } }
  }

  selected_field_ids = setunion(
    toset(["status"]),
    toset(var.extra_mark == "bold" ? ["body"] : []),
  )

  byline_validations = {
    body = jsonencode({ size = { max = 80 } })
    # The status rule always applies and its minimum exceeds its maximum.
    status = jsonencode({ size = { min = 8, max = 2 } })
  }

  summary_validation_lists = [
    var.extra_mark == "bold" ? [jsonencode({ size = { max = 100 } })] : [],
    # This validation always survives concat and its minimum exceeds its maximum.
    [jsonencode({ size = { min = 8, max = 2 } })],
  ]
}

variable "extra_mark" {
  type = string
}

output "mark_visibility" {
  type  = object({ disabled = optional(bool, false) })
  value = local.visibility_by_mark[var.extra_mark]
}

output "sole_visibility" {
  type  = object({ disabled = optional(bool, false) })
  value = one(values(local.visibility_by_mark))
}

output "normalized_visibility" {
  value = [
    # Lowercasing DISBALED preserves the typo. The conversion drops it and defaults disabled to false.
    for key in ["DISBALED"] : convert({ (lower(key)) = true }, object({ disabled = optional(bool, false) }))
  ]
}

output "trimmed_visibility" {
  value = [
    # Trimming the spaces leaves disbaled. The conversion drops it and defaults disabled to false.
    for key in [" disbaled "] : convert({ (trimspace(key)) = true }, object({ disabled = optional(bool, false) }))
  ]
}

output "field_visibility" {
  type  = list(object({ disabled = optional(bool, false) }))
  value = reverse(values({ for id, field in local.field_options : id => field.options if field.include }))
}

output "grouped_field_visibility" {
  type  = list(object({ disabled = optional(bool, false) }))
  value = { for field in local.field_options : "editor" => field.options... if field.include }["editor"]
}

output "selected_field_visibility" {
  type  = list(object({ disabled = optional(bool, false) }))
  value = [for id in sort(tolist(local.selected_field_ids)) : local.field_options[id].options]
}

output "status_field_visibility" {
  type  = object({ disabled = optional(bool, false) })
  value = anytrue([for id in local.selected_field_ids : id == "status"]) ? local.field_options.status.options : local.field_options.body.options
}

variable "gallery_options" {
  type = object({ omitted = optional(bool, false) })
  default = {
    # The declared object drops ommitted and uses the default false.
    ommitted = true
  }
}

resource "contentful_content_type" "page" {
  # The subtitle uses these bounds, which require at least 80 and at most 8 characters.
  for_each = { article = { min = 80, max = 8 } }

  space_id        = "example"
  environment_id  = "test"
  content_type_id = each.key
  name            = title(each.key)
  description     = ""
  display_field   = "title"

  fields = [
    {
      id        = "title"
      name      = "Title"
      type      = "Symbol"
      required  = true
      localized = false
      # The provider expects disabled and drops disable.
      disable = true
      # The minimum length exceeds the maximum.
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
        # The supported mark is italic.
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
        type      = "Link"
        link_type = "Asset"
        # linkContentType restricts Entry links and cannot restrict an Asset link.
        validations = [jsonencode({ linkContentType = ["image"] })]
      }
    },
    merge({
      id        = "status"
      name      = "Status"
      type      = "Symbol"
      required  = true
      localized = false
      validations = [
        # Neither five-character choice meets the eight-character minimum.
        jsonencode({ in = ["draft", "final"] }),
        jsonencode({ size = { min = 8 } }),
      ]
    }, try(local.visibility_by_field["status"], { disbaled = true })), # Terraform drops disbaled from the fallback, leaving disabled false.
    {
      id        = "caption"
      name      = "Caption"
      type      = "Symbol"
      required  = false
      localized = false
      validations = compact(values({
        advisory = var.extra_mark == "bold" ? jsonencode({ size = { max = 80 } }) : null
        # The message varies, but the minimum always exceeds the maximum.
        length = jsonencode({ size = { min = 8, max = 2 }, message = "Caption length for ${var.extra_mark}" })
      }))
    },
    {
      id        = "releaseDate"
      name      = "Release date"
      type      = "Date"
      required  = false
      localized = false
      validations = [jsonencode({
        # The minimum is later than the maximum by 0.8 nanoseconds.
        dateRange = { min = "2026-01-01T00:00:00.1234567899Z", max = "2026-01-01T00:00:00.1234567891Z" }
      })]
    },
    {
      id          = "summary"
      name        = "Summary"
      type        = "Symbol"
      required    = false
      localized   = false
      validations = coalescelist(concat(local.summary_validation_lists...), [])
    },
    {
      id          = "byline"
      name        = "Byline"
      type        = "Symbol"
      required    = false
      localized   = false
      validations = [for id in sort(tolist(local.selected_field_ids)) : local.byline_validations[id]]
    },
    {
      id        = "excerpt"
      name      = "Excerpt"
      type      = "Symbol"
      required  = false
      localized = false
      # Both minima exceed this instance's maximum of 8.
      validations = [jsonencode(
        var.extra_mark == "bold"
        ? { size = { min = 9, max = each.value.max } }
        : { size = { min = 12, max = each.value.max } }
      )]
    },
    {
      id        = "footer"
      name      = "Footer"
      type      = "RichText"
      required  = false
      localized = false
      validations = [jsonencode({
        # Removing code still leaves itlaic in every set. The supported mark is italic.
        enabledMarks = sort(tolist(setsubtract(
          toset(concat(var.extra_mark == "bold" ? ["bold"] : [], ["itlaic", "code"])),
          toset(["code"]),
        )))
      })]
    },
    {
      id        = "rating"
      name      = "Rating"
      type      = var.extra_mark == "bold" ? "Integer" : "Number"
      required  = false
      localized = false
      # Regular expressions apply to text fields. Both possible rating types are numeric.
      validations = [jsonencode({ regexp = { pattern = "^[0-9]+$" } })]
    },
    {
      id        = "wordCount"
      name      = "Word count"
      type      = "Integer"
      required  = false
      localized = false
      # The resource supplies a reversed range of 500 to 100.
      validations = [jsonencode({ range = terraform_data.editorial.input.word_count })]
    },
  ]
}
