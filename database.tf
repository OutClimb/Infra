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
