variable "proxmox" {
  description = "Proxmox Provider config"
  type = object({
    endpoint = string
    username = string
    ssh_key  = string
  })
}

variable "proxmox_api_token" {
  description = "Proxmox API token (set via TF_VAR_proxmox_api_token)"
  type      = string
  sensitive = true
}

variable "s3" {
  description = "s3 Backend config"
  type = object({
    name     = string
    region   = string
    endpoint = string
    bucket = optional(string, "tofu-states")
  })
}

variable "s3_access_key" {
  description = "s3 backend access key (set via TF_VAR_s3_access_key)"
  type      = string
  sensitive = true
}

variable "s3_secret_key" {
  description = "s3 backend secret key (set via TF_VAR_s3_secret_key)"
  type      = string
  sensitive = true
}

variable "cluster" {
  description = "Cluster configuration"
  type = object({
    region = string
    name   = string
    gateway = string
    ip = string
    vip = string
    ctrl = map(object({
      id   = number
      ip   = string
      node = string
    }))
    workers = map(object({
      id   = number
      ip   = string
      node = string
    }))
  })
}