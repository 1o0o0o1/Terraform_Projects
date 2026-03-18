############################################################
# Create instance(s)
############################################################

resource "proxmox_virtual_environment_vm" "this" {

  for_each = var.instances 

  vm_id = each.value["id"]
  name = each.key
  node_name = each.value.node_name  

  started = each.value.started
  
  clone {
    vm_id = var.template_vm.vm_id
    datastore_id = var.template_vm.datastore_id
    full = true
  }

  cpu {
      cores = each.value.cores
      type = "x86-64-v2-AES"
  }
  memory {
      dedicated = each.value.memory
  }
  disk {
      interface = "scsi0"
      datastore_id = each.value.datastore_id
      size = each.value.datastore_size
      file_format = each.value.datastore_format
  }
  initialization {
      user_account {
          username = var.vm_username
          password = var.vm_user_password
      }
      
      datastore_id = each.value.datastore_id
      ip_config {
          ipv4 {
              address = each.value.ipv4
              gateway = each.value.gateway
          }
      }
  }
  network_device {
    bridge = each.value.bridge
    model = "virtio"
  }
}