output "public_ip" {
  value = module.base_infra.public_ip

}

output "ssh_private_key" {
  value     = module.base_infra.ssh_private_key
  sensitive = true

}