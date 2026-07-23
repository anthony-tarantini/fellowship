resource "local_file" "ctrl_configs" {
  for_each        = data.talos_machine_configuration.ctrl

  content         = each.value.machine_configuration
  filename        = ".talos/talos-machine-config-${each.key}.yaml"
  file_permission = "0600"
}

resource "local_file" "worker_configs" {
  for_each        = data.talos_machine_configuration.workers

  content         = each.value.machine_configuration
  filename        = ".talos/talos-machine-config-${each.key}.yaml"
  file_permission = "0600"
}

resource "local_file" "talos_config" {
  content         = data.talos_client_configuration.this.talos_config
  filename        = ".talos/config"
  file_permission = "0600"
}

resource "local_file" "kube_config" {
  content         = talos_cluster_kubeconfig.this.kubeconfig_raw
  filename        = ".kube/config"
  file_permission = "0600"
}