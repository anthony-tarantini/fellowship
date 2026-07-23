resource "macaddress" "ctrl" {
  for_each = var.cluster.ctrl
}

data "talos_machine_configuration" "ctrl" {
  cluster_name     = var.cluster.name
  cluster_endpoint = local.cluster_endpoint
  machine_type     = "controlplane"
  machine_secrets  = talos_machine_secrets.this.machine_secrets

  for_each = var.cluster.ctrl

  config_patches = [
    templatefile("${path.module}/talos/controlplane.yaml.tftpl", {
      hostname : each.key
      region : var.cluster.region
      zone : each.value.node
      cilium_install : file("${path.module}/cilium/install.yaml")
      cilium_values : file("${path.module}/cilium/values.yaml")
    })
  ]
}

resource "talos_machine_configuration_apply" "ctrl" {
  depends_on = [proxmox_virtual_environment_vm.ctrl]
  client_configuration        = talos_machine_secrets.this.client_configuration

  for_each                    = var.cluster.ctrl

  node                        = each.value.ip
  machine_configuration_input = data.talos_machine_configuration.ctrl[each.key].machine_configuration

  lifecycle {
    replace_triggered_by = [proxmox_virtual_environment_vm.ctrl[each.key]]
  }
}

resource "proxmox_virtual_environment_vm" "ctrl" {
  for_each = var.cluster.ctrl

  node_name = each.value.node
  vm_id     = each.value.id
  name      = each.key
  tags = [var.cluster.name, "control"]
  on_boot   = true

  machine       = "q35"
  scsi_hardware = "virtio-scsi-single"
  bios          = "seabios"

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 4096
  }

  network_device {
    bridge      = "vmbr0"
    mac_address = macaddress.ctrl[each.key].address
    vlan_id     = 2
    firewall    = false
  }

  cdrom {
    interface = "ide0"
    file_id   = "orthanc:iso/talos-1.9.4-nocloud-amd64.iso"
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    iothread     = true
    cache        = "writethrough"
    discard      = "on"
    ssd          = true
    file_format  = "raw"
    size         = 32
  }

  boot_order = ["scsi0", "ide0"]

  operating_system {
    type = "l26"
  }

  initialization {
    datastore_id = "local-lvm"
    ip_config {
      ipv4 {
        address = "${each.value.ip}/24"
        gateway = var.cluster.gateway
      }
    }
  }
}