resource "proxmox_virtual_environment_vm" "accord" {

  name        = "accord"
  description = "Managed by Terraform"
  tags        = ["linux", "deployed", "mgmt"]
  on_boot     = true

  node_name = "pve-node-3"
  vm_id     = null # use the next free available id

  clone {
    vm_id        = 9000
    retries      = 3
    datastore_id = "local-lvm"
  }

  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"

  agent {
    enabled = true
  }
  stop_on_destroy = true

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
    floating  = 2048 # when equal to `dedicated` balloning is enabled
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 10
    discard      = "on"
    ssd          = true
    iothread     = true
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi1"
    size         = 30
    discard      = "on"
    ssd          = true
    iothread     = true
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  serial_device {}

  vga {
    type = "serial0"
  }

  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = "10.0.10.40/24"
        gateway = "10.0.10.1"
      }
    }

    dns {
      # domain  = 
      servers = ["10.0.10.1"]
    }

    user_account {
      username = "cloud"
    }
  }

}
