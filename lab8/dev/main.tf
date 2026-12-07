module "base_infra" {
  source = "../modules/network-vm"

  env           = var.env
  address_space = var.address_space
  subnet_prefix = var.subnet_prefix
  tags          = var.tags

}