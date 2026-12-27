import {
  to = digitalocean_spaces_bucket.assets
  id = "${var.region},${local.assets_bucket_name}"
}

resource "digitalocean_spaces_bucket" "assets" {
  name   = local.assets_bucket_name
  region = var.region
  acl    = "private"

  lifecycle {
    prevent_destroy = true
  }
}

resource "digitalocean_spaces_key" "app" {
  name = local.app_spaces_key_name

  grant {
    bucket     = digitalocean_spaces_bucket.assets.name
    permission = "readwrite"
  }
}
