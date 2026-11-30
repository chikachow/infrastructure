resource "contentful_webhook" "test" {
  space_id = local.space_id

  name   = "test"
  active = false

  topics = [
    "Entry.publish",
    "Entry.unpublish",
  ]
  filters = [
    {
      equals = {
        doc   = "sys.environment.sys.id"
        value = "test"
      }
    },
  ]

  url = "https://example.org/webhook"
  headers = {
    X-Contentful-Secret = {
      secret = true
    }
    X-Contentful-Test = {
      value = "test"
    }
  }
  transformation = {
    content_type           = "application/vnd.contentful.management.v1+json; charset=utf-8"
    include_content_length = true
  }
}
