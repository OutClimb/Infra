resource "digitalocean_spaces_bucket" "assets" {
  name   = local.assets_bucket_name
  region = var.region
  acl    = "private"

  lifecycle {
    prevent_destroy = true
  }
}

# Cold Storage buckets can only be created in the DigitalOcean Control Panel,
# so this bucket is created by hand and adopted into state.
import {
  to = digitalocean_spaces_bucket.database_backups
  id = "${var.region},${local.database_backups_bucket_name}"
}

resource "digitalocean_spaces_bucket" "database_backups" {
  name   = local.database_backups_bucket_name
  region = var.region
  acl    = "private"

  lifecycle {
    prevent_destroy = true
  }
}
