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

output "database_backups_bucket_endpoint" {
  description = "Endpoint of the database backups Cold Storage Space."
  value       = digitalocean_spaces_bucket.database_backups.bucket_domain_name
}
