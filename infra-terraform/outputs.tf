output "master_ip" {
  value = module.vm_master.public_ip
}

output "worker_ip" {
  value = module.vm_worker.public_ip
}

output "srv_ip" {
  value = module.vm_srv.public_ip
}

output "ansible_inventory_ini" {
  value = <<EOT
[k8s_master]
${module.vm_master.public_ip} ansible_user=${var.ssh_username}

[k8s_workers]
${module.vm_worker.public_ip} ansible_user=${var.ssh_username}

[srv]
${module.vm_srv.public_ip} ansible_user=${var.ssh_username}

[all:vars]
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOT
}

output "ansible_inventory_yaml" {
  value = {
    all = {
      hosts = {
        k8s_master = { ansible_host = module.vm_master.public_ip, ansible_user = var.ssh_username }
        k8s_worker = { ansible_host = module.vm_worker.public_ip, ansible_user = var.ssh_username }
        srv        = { ansible_host = module.vm_srv.public_ip, ansible_user = var.ssh_username }
      }
      children = {
        k8s_master = { hosts = { k8s_master = {} } }
        k8s_workers = { hosts = { k8s_worker = {} } }
        srv = { hosts = { srv = {} } }
      }
    }
  }
}
