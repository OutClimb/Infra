resource "digitalocean_reserved_ip" "web" {
  region = var.region
}

resource "digitalocean_reserved_ip_assignment" "web" {
  ip_address = digitalocean_reserved_ip.web.ip_address
  droplet_id = digitalocean_droplet.web.id

  lifecycle {
    create_before_destroy = true
  }
}

resource "digitalocean_reserved_ipv6" "web" {
  region_slug = var.region
}

resource "digitalocean_reserved_ipv6_assignment" "web" {
  ip         = digitalocean_reserved_ipv6.web.ip
  droplet_id = digitalocean_droplet.web.id

  lifecycle {
    create_before_destroy = true
  }
}
