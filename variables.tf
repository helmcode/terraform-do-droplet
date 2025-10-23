variable "droplet_name" {
  description = "The name of the droplet"
  type        = string
}

variable "droplet_size" {
  description = "Droplet size (ex: s-1vcpu-1gb, s-2vcpu-2gb, etc)"
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "droplet_image" {
  description = "Base image of the droplet"
  type        = string
  default     = "ubuntu-22-04-x64"
}

variable "region" {
  description = "Region where the droplet will be created"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the droplet will be placed"
  type        = string
  default     = null
}

variable "enable_ipv6" {
  description = "Enable IPv6 for the droplet"
  type        = bool
  default     = false
}

variable "floating_ip" {
  description = "ID for a Floating IP assigned to the droplet"
  type        = string
  default     = null
}

# SSH Keys
variable "ssh_keys" {
  description = "List of IDs or fingerprints for the droplet access"
  type        = list(string)
  default     = []
}

# Configuración adicional
variable "user_data" {
  description = "cloud-init script for droplet startup"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tag list applied to the droplet and the firewall"
  type        = list(string)
  default     = []
}

variable "project_id" {
  description = "Project ID where the resources will be assigned"
  type        = string
  default     = null
}

# Opciones de respaldo y monitoreo
variable "enable_monitoring" {
  description = "Enable droplet monitoring"
  type        = bool
  default     = true
}

variable "enable_backups" {
  description = "Enable automatic backups"
  type        = bool
  default     = false
}

variable "droplet_agent" {
  description = "Install DigitalOcean agent"
  type        = bool
  default     = true
}

variable "graceful_shutdown" {
  description = "Enable graceful shutdown"
  type        = bool
  default     = true
}

variable "resize_disk" {
  description = "Resize disk on droplet shape change"
  type        = bool
  default     = true
}

# Lifecycle
variable "create_before_destroy" {
  description = "Create new droplet before deleteing the old one"
  type        = bool
  default     = false
}

# Variables del Firewall
variable "inbound_rules" {
  description = "Inbound rules"
  type = list(object({
    protocol                   = string
    port_range                 = optional(string)
    source_addresses          = optional(list(string))
    source_droplet_ids        = optional(list(string))
    source_tags              = optional(list(string))
    source_load_balancer_uids = optional(list(string))
    source_kubernetes_ids     = optional(list(string))
  }))
  default = [
    {
      protocol         = "tcp"
      port_range       = "22"
      source_addresses = ["0.0.0.0/0", "::/0"]
    }
  ]
}

variable "outbound_rules" {
  description = "Outbound rules"
  type = list(object({
    protocol                        = string
    port_range                      = optional(string)
    destination_addresses          = optional(list(string))
    destination_droplet_ids        = optional(list(string))
    destination_tags              = optional(list(string))
    destination_load_balancer_uids = optional(list(string))
    destination_kubernetes_ids     = optional(list(string))
  }))
  default = [
    {
      protocol              = "tcp"
      port_range           = "all"
      destination_addresses = ["0.0.0.0/0", "::/0"]
    },
    {
      protocol              = "udp"
      port_range           = "all"
      destination_addresses = ["0.0.0.0/0", "::/0"]
    },
    {
      protocol              = "icmp"
      destination_addresses = ["0.0.0.0/0", "::/0"]
    }
  ]
}

variable "firewall_tags" {
  description = "Tags applied only for the firewall"
  type        = list(string)
  default     = []
}
