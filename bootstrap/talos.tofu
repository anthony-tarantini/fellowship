locals {
  cluster_endpoint = "https://${var.cluster.ip}:6443"
}

resource "talos_machine_secrets" "this" {
  talos_version = "v1.9.4"
}

data "talos_client_configuration" "this" {
  cluster_name         = var.cluster.name
  client_configuration = talos_machine_secrets.this.client_configuration
  endpoints            = [for k, v in var.cluster.ctrl : v.ip]
  nodes = concat([for k, v in var.cluster.workers : v.ip], [for k, v in var.cluster.ctrl : v.ip])
}

resource "talos_machine_bootstrap" "this" {
  depends_on = [
    talos_machine_configuration_apply.ctrl,
    talos_machine_configuration_apply.workers,
  ]

  node                 = var.cluster.ip
  endpoint             = var.cluster.ip
  client_configuration = talos_machine_secrets.this.client_configuration
}

resource "talos_cluster_kubeconfig" "this" {
  depends_on = [
    talos_machine_bootstrap.this,
  ]
  node                 = var.cluster.ip
  endpoint             = var.cluster.ip
  client_configuration = talos_machine_secrets.this.client_configuration
  timeouts = {
    read = "1m"
  }
}