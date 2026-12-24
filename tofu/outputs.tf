output "reserved_ipv4" {
  description = "Reserved IPv4 address assigned to the Droplet."
  value       = digitalocean_reserved_ip.web.ip_address
}

output "reserved_ipv6" {
  description = "Reserved IPv6 address assigned to the Droplet."
  value       = digitalocean_reserved_ipv6.web.ip
}

output "database_host" {
  description = "Hostname of the PostgreSQL cluster."
  value       = digitalocean_database_cluster.postgres.host
}

output "database_private_host" {
  description = "Private-network hostname of the PostgreSQL cluster."
  value       = digitalocean_database_cluster.postgres.private_host
}

output "assets_bucket_endpoint" {
  description = "Endpoint of the assets Space."
  value       = digitalocean_spaces_bucket.assets.bucket_domain_name
}

output "db_backup_bucket_endpoint" {
  description = "Endpoint of the database backups Cold Storage Space."
  value       = digitalocean_spaces_bucket.db_backup.bucket_domain_name
}

output "database_port" {
  description = "Port of the PostgreSQL cluster."
  value       = digitalocean_database_cluster.postgres.port
}

output "database_admin_username" {
  description = "Admin user of the PostgreSQL cluster, used only to grant the app user its privileges."
  value       = digitalocean_database_cluster.postgres.user
}

output "database_admin_password" {
  description = "Password of the PostgreSQL cluster's admin user."
  value       = digitalocean_database_cluster.postgres.password
  sensitive   = true
}

output "app_database_name" {
  description = "Database the app uses."
  value       = digitalocean_database_db.app.name
}

output "app_database_username" {
  description = "Database user the app connects as."
  value       = digitalocean_database_user.app.name
}

output "app_database_password" {
  description = "Password of the app's database user."
  value       = digitalocean_database_user.app.password
  sensitive   = true
}

output "spaces_endpoint" {
  description = "S3-compatible endpoint for Spaces in this region."
  value       = local.spaces_endpoint
}

output "assets_bucket_name" {
  description = "Name of the assets Space."
  value       = digitalocean_spaces_bucket.assets.name
}

output "app_spaces_access_key" {
  description = "Access key ID of the app's Spaces key, scoped to the assets bucket."
  value       = digitalocean_spaces_key.app.access_key
}

output "app_spaces_secret_key" {
  description = "Secret key of the app's Spaces key."
  value       = digitalocean_spaces_key.app.secret_key
  sensitive   = true
}

output "db_backup_bucket_name" {
  description = "Name of the db_backup Space."
  value       = digitalocean_spaces_bucket.db_backup.name
}

output "backup_spaces_access_key" {
  description = "Access key ID of the backup's Spaces key, scoped to the db_backup bucket."
  value       = digitalocean_spaces_key.backup.access_key
}

output "backup_spaces_secret_key" {
  description = "Secret key of the backup's Spaces key."
  value       = digitalocean_spaces_key.backup.secret_key
  sensitive   = true
}


output "droplet_ssh_host_public_key" {
  description = "SSH host public key of the Droplet. It survives rebuilds because OpenTofu generates it."
  value       = trimspace(tls_private_key.droplet_ssh_host.public_key_openssh)
}
