# outputs.tf - Salidas del módulo de Droplets en DigitalOcean

# Información del Droplet
output "droplet_id" {
  description = "Droplet ID"
  value       = digitalocean_droplet.main.id
}

output "droplet_urn" {
  description = "Droplet URN"
  value       = digitalocean_droplet.main.urn
}
output "droplet_ipv4_address" {
  description = "Public IPv4 assigned"
  value       = digitalocean_droplet.main.ipv4_address
}

output "droplet_ipv4_address_private" {
  description = "Private IPv4 assigned"
  value       = digitalocean_droplet.main.ipv4_address_private
}

output "droplet_ipv6_address" {
  description = "IPv6 assigned"
  value       = var.enable_ipv6 ? digitalocean_droplet.main.ipv6_address : null
}

# Información del Firewall
output "firewall_id" {
  description = "Firewall ID"
  value       = digitalocean_firewall.main.id
}

output "floating_ip_address" {
  description = "Floating IP assigned to the droplet"
  value       = var.floating_ip != null ? var.floating_ip : digitalocean_droplet.main.ipv4_address
}
