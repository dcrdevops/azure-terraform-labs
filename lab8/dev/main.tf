moved {
  from = module.base_infra
  to = module.base_infra_vm
}

module "base_infra_vm" {
  source = "../modules/network-vm"

  env           = var.env
  address_space = var.address_space
  subnet_prefix = var.subnet_prefix
  tags          = var.tags

}