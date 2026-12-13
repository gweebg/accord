resource "proxmox_virtual_environment_vm" "accord" {

  name        = var.vm_name
  description = "Managed by Terraform"
  tags        = var.vm_tags
  on_boot     = true

  node_name = var.node_name
  vm_id     = null # use the next free available id

  clone {
    vm_id        = var.vm_template_id
    retries      = 3
    datastore_id = var.disk_datastore_id
  }

  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"

  agent {
    enabled = true
  }
  stop_on_destroy = true

  cpu {
    cores = var.vm_cores
    type  = "host"
  }

  memory {
    dedicated = var.vm_memory_mb
    floating  = var.vm_memory_mb # when equal to `dedicated` balloning is enabled
  }

  disk {
    datastore_id = var.disk_datastore_id
    interface    = "scsi0"
    size         = var.disk_os_gb
    discard      = "on"
    ssd          = true
    iothread     = true
  }

  disk {
    datastore_id = var.disk_datastore_id
    interface    = "scsi1"
    size         = var.disk_data_gb
    discard      = "on"
    ssd          = true
    iothread     = true
  }

  network_device {
    bridge  = "vmbr0"
    model   = "virtio"
    vlan_id = var.net_vlan_id
  }

  serial_device {}

  vga {
    type = "serial0"
  }

  initialization {
    datastore_id = var.disk_datastore_id

    ip_config {
      ipv4 {
        address = var.net_ip_cidr
        gateway = var.net_gateway
      }
    }

    dns {
      domain  = var.dns_domain
      servers = var.dns_servers
    }

    user_account {
      username = var.ci_user
    }
  }

}
