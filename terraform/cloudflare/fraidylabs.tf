variable "cloudflare_fraidylabs_zone_id" {
  type      = string
  sensitive = true
}

# fraidylabs.com is hosted on Vercel, which needs the records unproxied
resource "cloudflare_dns_record" "fraidylabs_apex" {
  zone_id = var.cloudflare_fraidylabs_zone_id
  content = "8bac39f51b76e0b5.vercel-dns-017.com"
  name    = "fraidylabs.com"
  proxied = false
  ttl     = 1
  type    = "CNAME"
}

resource "cloudflare_dns_record" "fraidylabs_www" {
  zone_id = var.cloudflare_fraidylabs_zone_id
  content = "8bac39f51b76e0b5.vercel-dns-017.com"
  name    = "www.fraidylabs.com"
  proxied = false
  ttl     = 1
  type    = "CNAME"
}
