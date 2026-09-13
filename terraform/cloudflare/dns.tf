resource "cloudflare_dns_record" "discord" {
  zone_id = var.cloudflare_zone_id
  content = "dh=ae86f380afa461843a109b2bced4a3b8484b842a"
  name    = "_discord.isujith.dev"
  ttl     = 3600
  type    = "TXT"
}

# Zoho Mail (India) inbound mail servers
resource "cloudflare_dns_record" "mx" {
  zone_id  = var.cloudflare_zone_id
  content  = "mx.zoho.in"
  name     = "isujith.dev"
  priority = 10
  ttl      = 3600
  type     = "MX"
}

resource "cloudflare_dns_record" "mx2" {
  zone_id  = var.cloudflare_zone_id
  content  = "mx2.zoho.in"
  name     = "isujith.dev"
  priority = 20
  ttl      = 3600
  type     = "MX"
}

resource "cloudflare_dns_record" "mx3" {
  zone_id  = var.cloudflare_zone_id
  content  = "mx3.zoho.in"
  name     = "isujith.dev"
  priority = 50
  ttl      = 3600
  type     = "MX"
}

# Zoho Mail SPF
resource "cloudflare_dns_record" "spf" {
  zone_id = var.cloudflare_zone_id
  content = "v=spf1 include:zoho.in ~all"
  name    = "isujith.dev"
  ttl     = 3600
  type    = "TXT"
}
