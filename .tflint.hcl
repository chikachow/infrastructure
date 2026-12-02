plugin "provider-schema" {
  enabled   = true
  source    = "github.com/cysp/tflint-ruleset-provider-schema"
  version   = "0.1.2"
  signature = "attestation"
}

plugin "contentful" {
  enabled   = true
  source    = "github.com/cysp/tflint-ruleset-contentful"
  version   = "0.1.0"
  signature = "attestation"
}
