plugin "provider-schema" {
  enabled   = true
  source    = "github.com/cysp/tflint-ruleset-provider-schema"
  version   = "0.1.10"
  signature = "attestation"
}

plugin "contentful" {
  enabled   = true
  source    = "github.com/cysp/tflint-ruleset-contentful"
  version   = "0.2.8"
  signature = "attestation"
}

rule "provider_schema_discarded_typed_object_attribute" {
  enabled = true
}
