# Reuse the team's Passkeys provider without changing login methods for other apps.
data "cloudflare_zero_trust_access_identity_providers" "bower" {
  account_id = local.account_id
}

locals {
  bower_hostname = "bower.chikachow.org"
  bower_passkeys = [
    for idp in data.cloudflare_zero_trust_access_identity_providers.bower.result :
    idp.id if idp.type == "passkeys"
  ]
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

  allowed_idps               = local.bower_passkeys
  auto_redirect_to_identity  = false
  http_only_cookie_attribute = true
  options_preflight_bypass   = false

  policies = [{
    name       = "Bower owner"
    precedence = 1
    decision   = "allow"
    include    = [{ email = { email = "s@chikachow.org" } }]
    require    = [{ login_method = { id = one(local.bower_passkeys) } }]
  }]

  lifecycle {
    prevent_destroy = true

    precondition {
      condition     = length(local.bower_passkeys) == 1 && length(compact(local.bower_passkeys)) == 1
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
  default     = false
}

resource "cloudflare_workers_custom_domain" "bower" {
  count = var.bower_custom_domain_enabled ? 1 : 0

  account_id = local.account_id
  zone_id    = local.chikachow_org_zone_id

  hostname = cloudflare_zero_trust_access_application.bower.domain
  service  = "bower"
}
