variable "project_name" {
  description = "Prefix used when naming resources."
  type        = string
  default     = "outclimb"
}

variable "region" {
  description = "DigitalOcean region for all resources."
  type        = string
  default     = "tor1"
}

variable "droplet_image" {
  description = "Droplet image slug. Keep on the latest Ubuntu LTS."
  type        = string
  default     = "ubuntu-26-04-x64"
}

variable "droplet_size" {
  description = "Droplet plan: Regular CPU, 1 vCPU, 512 MB RAM, 10 GB SSD."
  type        = string
  default     = "s-1vcpu-512mb-10gb"
}

variable "droplet_backup_weekday" {
  description = "Day of the week the weekly Droplet backup runs."
  type        = string
  default     = "SUN"
}

variable "droplet_backup_hour" {
  description = "UTC hour the weekly Droplet backup window starts (0, 4, 8, 12, 16 or 20)."
  type        = number
  default     = 4
}

variable "ssh_key_fingerprints" {
  description = "Fingerprints of DigitalOcean account SSH keys installed on the Droplet. Changing this rebuilds the Droplet."
  type        = list(string)
}

variable "database_version" {
  description = "PostgreSQL major version."
  type        = string
  default     = "18"
}

variable "database_size" {
  description = "Managed database plan: Regular CPU, 1 vCPU, 1 GB RAM."
  type        = string
  default     = "db-s-1vcpu-1gb"
}
