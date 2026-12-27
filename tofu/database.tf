resource "digitalocean_database_cluster" "postgres" {
  name       = local.database_cluster_name
  engine     = "pg"
  version    = var.database_version
  size       = var.database_size
  region     = var.region
  node_count = 1
  tags       = local.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "digitalocean_database_firewall" "postgres" {
  cluster_id = digitalocean_database_cluster.postgres.id

  rule {
    type  = "droplet"
    value = digitalocean_droplet.web.id
  }
}

resource "digitalocean_database_db" "app" {
  cluster_id = digitalocean_database_cluster.postgres.id
  name       = local.app_database_name

  lifecycle {
    prevent_destroy = true
  }
}

resource "digitalocean_database_user" "app" {
  cluster_id = digitalocean_database_cluster.postgres.id
  name       = local.app_database_username

  lifecycle {
    ignore_changes = [settings]
  }
}
