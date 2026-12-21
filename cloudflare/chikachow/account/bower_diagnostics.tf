# Provision the credential directly into the owner's Keychain. Terraform
# references its ID only and never manages or reads the client secret.
data "cloudflare_zero_trust_access_service_tokens" "bower_diagnostics" {
  account_id = local.account_id
  name       = "Bower private diagnostics"
}

resource "cloudflare_zero_trust_access_application" "bower_diagnostics" {
  # The hostname remains protected by the passkey application until the
  # dedicated token exists. Duplicate names must fail planning.
  count = length(data.cloudflare_zero_trust_access_service_tokens.bower_diagnostics.result) == 0 ? 0 : 1

  account_id = local.account_id
  name       = "Bower private diagnostics"
  type       = "self_hosted"
  domain     = "${local.bower_hostname}/api/v1/diagnostics"

  destinations = [{
    type = "public"
    uri  = "${local.bower_hostname}/api/v1/diagnostics"
  }]

  session_duration           = "15m"
  http_only_cookie_attribute = true
  options_preflight_bypass   = false

  policies = [{
    name       = "Bower diagnostic reader"
    precedence = 1
    decision   = "non_identity"
    include = [{
      service_token = {
        token_id = one(data.cloudflare_zero_trust_access_service_tokens.bower_diagnostics.result).id
      }
    }]
  }]

  lifecycle {
    precondition {
      condition     = timecmp(one(data.cloudflare_zero_trust_access_service_tokens.bower_diagnostics.result).expires_at, timeadd(plantimestamp(), "2160h")) <= 0
      error_message = "Use a dedicated diagnostics service token with at most 90 days remaining."
    }
  }
}
