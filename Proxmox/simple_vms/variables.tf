########################################
# Poroxmox
########################################

variable "proxmoxVE" {
  description = "Proxmox config variables. Whitout sensative data"
  type = object({
    api_url = string
  })

  default = {
    api_url = "https://proxmox.local:8006/api2/json"
  }

}


variable "proxmoxVE_username" {
  type    = string
  default = "terraform"
}

#
# Be careful! Passwords are not recommended for production use. 
# Consider using tokens instead. 
#

variable "proxmoxVE_password" {
  type      = string
  sensitive = true
}





########################################
# VM Template
########################################

variable "template_vm" {
  description = "A template for creating virtual machines. This assumes you've created a ready-made image in Proxmox"
  type = object({
    vm_id        = number
    datastore_id = string
  })

  default = {
    vm_id           = 0 
    datastore_id = "local-lvm"
  }
}



########################################
# Instances 
########################################

variable "instances" {
  type = map(object({
    
    id = number 
    node_name = string
    datastore_id = string
    datastore_size = number

    # OPTIONAL VALUES
    started = optional(bool, false)
    name_prefix = optional(string, "default_name_prefix")
    tags = optional(string, null)
    
    # resources
    cores = optional(number, 2)
    memory = optional(number, 512)
    datastore_format = optional(string, "raw")

    # network
    bridge = optional(string, "vmbr0")
    ipv4 = optional(string, "dhcp")
    gateway = optional(string, null)
    dns = optional(string, "8.8.8.8")
  }))
  
  default = {
    "default" = {
      id = 1000
      node_name = "pve"
      datastore_id = "local-lvm"
      datastore_size = 1 
    }
  }
}

variable "vm_username" {
  type    = string
  default = "vm_user"
}

variable "vm_user_password" {
  type      = string
  sensitive = true
}

