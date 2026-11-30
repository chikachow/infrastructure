resource "contentful_webhook" "test" {
  active = false
  filters = [
    {
      equals = {
        doc   = "sys.environment.sys.id"
        value = "test"
      }
    },
  ]
  headers = {
    X-Contentful-Secret = {
      secret = true
    }
    X-Contentful-Test = {
      secret = false
      value  = "test"
    }
  }
  name     = "test"
  space_id = local.space_id
  topics = [
    "Entry.publish",
    "Entry.unpublish",
  ]
  transformation = {
    content_type           = "application/vnd.contentful.management.v1+json; charset=utf-8"
    include_content_length = true
  }
  url = "https://example.org/webhook"
}
