output "public_ip" {
  value = module.base_infra_vm.public_ip

}

output "ssh_private_key" {
  value     = module.base_infra_vm.ssh_private_key
  sensitive = true

}