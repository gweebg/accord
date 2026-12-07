data "proxmox_virtual_environment_version" "pve" {}

output "pve_version" {
  value = data.proxmox_virtual_environment_version.pve.version
}
