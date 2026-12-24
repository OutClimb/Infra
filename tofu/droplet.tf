resource "tls_private_key" "droplet_ssh_host" {
  algorithm = "ED25519"
}

locals {
  droplet_cloud_config = {
    ssh_deletekeys  = true
    ssh_genkeytypes = []
    ssh_keys = {
      ed25519_private = tls_private_key.droplet_ssh_host.private_key_openssh
      ed25519_public  = trimspace(tls_private_key.droplet_ssh_host.public_key_openssh)
    }
  }
}

resource "digitalocean_droplet" "web" {
  name      = local.droplet_name
  region    = var.region
  image     = var.droplet_image
  size      = var.droplet_size
  ipv6      = true
  ssh_keys  = var.ssh_key_fingerprints
  tags      = local.tags
  user_data = "#cloud-config\n${yamlencode(local.droplet_cloud_config)}"

  backups = true
  backup_policy {
    plan    = "weekly"
    weekday = var.droplet_backup_weekday
    hour    = var.droplet_backup_hour
  }
}
