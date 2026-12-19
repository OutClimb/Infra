locals {
  droplet_name           = "${var.project_name}-web"
  database_cluster_name  = "${var.project_name}-postgres"
  assets_bucket_name     = "${var.project_name}-assets"
  db_backup_bucket_name  = "${var.project_name}-db-backup"
  firewall_name          = "${var.project_name}-web"
  app_database_name      = var.project_name
  app_database_username  = var.project_name
  app_spaces_key_name    = "${var.project_name}-app"
  backup_spaces_key_name = "${var.project_name}-db-backup"
  spaces_endpoint        = "https://${var.region}.digitaloceanspaces.com"
  tags                   = [var.project_name]

  all_ipv4 = "0.0.0.0/0"
  all_ipv6 = "::/0"
}
