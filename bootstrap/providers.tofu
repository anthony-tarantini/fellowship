terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.73.0"
    }
    macaddress = {
      source = "ivoronin/macaddress"
      version = "0.3.2"
    }
    talos = {
      source = "siderolabs/talos"
      version = "0.7.1"
    }
  }

  backend "s3" {
    bucket = var.s3.bucket
    key = "${var.s3.name}.tfstate"

    endpoint = var.s3.endpoint
    region = var.s3.region
    access_key = var.s3_access_key
    secret_key = var.s3_secret_key

    skip_credentials_validation = true
    skip_metadata_api_check = true
    skip_region_validation = true
    force_path_style = true
  }
}

provider "proxmox" {
  endpoint = var.proxmox.endpoint
  insecure = true

  api_token = var.proxmox_api_token
  ssh {
    private_key = file(var.proxmox.ssh_key)
    username = var.proxmox.username
  }
}

provider "macaddress" {}

provider "talos" {}