variable "node_name" {
  description = "PVE node to create the VM on"
  type        = string
  default     = "pve-node-3"
}

variable "vm_template_id" {
  description = "VM ID of the cloud-init template to clone"
  type        = number
  default     = 9000
}

variable "vm_name" {
  description = "VM name (also becomes the hostname)"
  type        = string
}

variable "vm_tags" {
  type    = list(string)
  default = ["linux", "mgmt", "terraform"]
}

variable "disk_datastore_id" {
  description = "Storage for the VM disks and cloud-init drive"
  type        = string
  default     = "local-lvm"
}

variable "vm_cores" {
  type    = number
  default = 2
}

variable "vm_memory_mb" {
  type    = number
  default = 4096
}

variable "disk_os_gb" {
  description = "Operating system disk size"
  type        = number
  default     = 15
}

variable "disk_data_gb" {
  description = "Data disk size, used for service data"
  type        = number
  default     = 30
}

variable "net_vlan_id" {
  description = "VLAN tag for the NIC, or null for untagged"
  type        = number
  default     = null
}

variable "net_ip_cidr" {
  description = "Static IPv4 address with prefix, e.g. 10.0.20.10/24"
  type        = string
}

variable "net_gateway" {
  type = string
}

variable "dns_servers" {
  type = list(string)
}

variable "dns_domain" {
  description = "Search domain, e.g. home.lan"
  type        = string
}

variable "ci_user" {
  description = "User cloud-init creates"
  type        = string
  default     = "cloud"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/id_ed25519.pub"
}
