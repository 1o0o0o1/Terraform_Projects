terraform {
  required_providers {
    proxmox = {
      source  = "registry.terraform.io/bpg/proxmox"
      version = "0.97.0"
    }
  }
}

provider "proxmox" {
  endpoint = var.proxmoxVE.api_url
  #api_token = "${var.proxmox_api_token_id}=${var.proxmox_api_token_secret}"

  username = var.proxmoxVE_username
  password = var.proxmoxVE_password

  insecure = true
}
