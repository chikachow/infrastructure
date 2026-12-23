resource "cloudflare_dns_record" "booze_clerk" {
  for_each = {
    "clerk"           = "frontend-api.clerk.services"
    "accounts"        = "accounts.clerk.services"
    "clkmail"         = "mail.psymo65v8h3p.clerk.services"
    "clk._domainkey"  = "dkim1.psymo65v8h3p.clerk.services"
    "clk2._domainkey" = "dkim2.psymo65v8h3p.clerk.services"
  }

  zone_id = local.zone_id
  name    = "${each.key}.booze.chikachow.org"
  type    = "CNAME"
  content = each.value
  proxied = false
  ttl     = 1 # Auto
}
