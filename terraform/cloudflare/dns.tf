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

# tools.isujith.dev is hosted on Vercel, which needs the record unproxied
resource "cloudflare_dns_record" "tools" {
  zone_id = var.cloudflare_zone_id
  content = "079aae4427030840.vercel-dns-017.com"
  name    = "tools.isujith.dev"
  proxied = false
  ttl     = 1
  type    = "CNAME"
}

# Old address, redirects to tools.isujith.dev
resource "cloudflare_dns_record" "investment_tools" {
  zone_id = var.cloudflare_zone_id
  content = "079aae4427030840.vercel-dns-017.com"
  name    = "investment-tools.isujith.dev"
  proxied = false
  ttl     = 1
  type    = "CNAME"
}
