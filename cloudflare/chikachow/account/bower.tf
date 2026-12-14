data "cloudflare_zero_trust_access_identity_providers" "bower" {
  account_id = local.account_id
}

locals {
  bower_hostname = "bower.chikachow.org"
  bower_passkeys_id = one([
    for idp in data.cloudflare_zero_trust_access_identity_providers.bower.result :
    idp.id if idp.type == "passkeys"
  ])
}

resource "cloudflare_zero_trust_access_application" "bower" {
  account_id = local.account_id
  name       = "Bower"
  type       = "self_hosted"
  domain     = local.bower_hostname

  destinations = [{
    type = "public"
    uri  = local.bower_hostname
  }]

  allowed_idps               = [local.bower_passkeys_id]
  auto_redirect_to_identity  = false
  http_only_cookie_attribute = true
  options_preflight_bypass   = false

  policies = [{
    name       = "Bower owner"
    precedence = 1
    decision   = "allow"
    include    = [{ email = { email = "s@chikachow.org" } }]
    require    = [{ login_method = { id = local.bower_passkeys_id } }]
  }]

  lifecycle {
    prevent_destroy = true

    precondition {
      condition     = local.bower_passkeys_id != null && local.bower_passkeys_id != ""
      error_message = "Bower requires exactly one configured Access Passkeys provider with an ID."
    }
  }
}

output "bower_access_aud" {
  description = "Application audience for the Bower Worker's ACCESS_AUD binding."
  value       = cloudflare_zero_trust_access_application.bower.aud
}

variable "bower_custom_domain_enabled" {
  description = "Publish the custom domain after verifying Access and deploying the private Bower Worker."
  type        = bool
  default     = true
}

resource "cloudflare_workers_custom_domain" "bower" {
  count = var.bower_custom_domain_enabled ? 1 : 0

  account_id = local.account_id
  zone_id    = local.chikachow_org_zone_id

  hostname = cloudflare_zero_trust_access_application.bower.domain
  service  = "bower"
}

resource "cloudflare_ai_gateway" "bower" {
  account_id = local.account_id
  id         = "bower"

  authentication             = true
  collect_logs               = false
  logpush                    = false
  cache_invalidate_on_update = true
  cache_ttl                  = 0
  rate_limiting_interval     = 0
  rate_limiting_limit        = 0
  retry_max_attempts         = 1
  workers_ai_billing_mode    = "postpaid"

  spend_limits = {
    enabled = true
    rules = [{
      enabled    = true
      limit      = 10
      limit_type = "cost"
      technique  = "fixed"
      window     = 30 * 24 * 60 * 60
    }]
  }

  lifecycle {
    prevent_destroy = true
  }
}
