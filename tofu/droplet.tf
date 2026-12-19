resource "digitalocean_droplet" "web" {
  name     = local.droplet_name
  region   = var.region
  image    = var.droplet_image
  size     = var.droplet_size
  ipv6     = true
  ssh_keys = var.ssh_key_fingerprints
  tags     = local.tags

  backups = true
  backup_policy {
    plan    = "weekly"
    weekday = var.droplet_backup_weekday
    hour    = var.droplet_backup_hour
  }
}
