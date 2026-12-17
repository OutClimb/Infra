data "http" "cloudflare_ipv4_ranges" {
  url = "https://www.cloudflare.com/ips-v4"
}

data "http" "cloudflare_ipv6_ranges" {
  url = "https://www.cloudflare.com/ips-v6"
}

locals {
  cloudflare_ranges = compact(split("\n", join("\n", [
    data.http.cloudflare_ipv4_ranges.response_body,
    data.http.cloudflare_ipv6_ranges.response_body,
  ])))
}

resource "digitalocean_firewall" "web" {
  name        = local.firewall_name
  droplet_ids = [digitalocean_droplet.web.id]

  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = [local.all_ipv4, local.all_ipv6]
  }

  inbound_rule {
    protocol         = "tcp"
    port_range       = "443"
    source_addresses = local.cloudflare_ranges
  }

  # DigitalOcean firewalls block all outbound traffic unless it is explicitly allowed.
  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = [local.all_ipv4, local.all_ipv6]
  }

  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = [local.all_ipv4, local.all_ipv6]
  }

  outbound_rule {
    protocol              = "icmp"
    destination_addresses = [local.all_ipv4, local.all_ipv6]
  }
}
