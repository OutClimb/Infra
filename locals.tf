locals {
  droplet_name                 = "${var.project_name}-web"
  database_cluster_name        = "${var.project_name}-postgres"
  assets_bucket_name           = "${var.project_name}-assets"
  db_backup_bucket_name        = "${var.project_name}-db-backup"
  firewall_name                = "${var.project_name}-web"
  tags                         = [var.project_name]

  all_ipv4 = "0.0.0.0/0"
  all_ipv6 = "::/0"
}
