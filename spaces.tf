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

import {
  to = digitalocean_spaces_bucket.db_backup
  id = "${var.region},${local.db_backup_bucket_name}"
}

resource "digitalocean_spaces_bucket" "db_backup" {
  name   = local.db_backup_bucket_name
  region = var.region
  acl    = "private"

  lifecycle {
    prevent_destroy = true
    # Cold Storage buckets reject PutBucketAcl with 501 NotImplemented.
    ignore_changes = [acl]
  }
}
