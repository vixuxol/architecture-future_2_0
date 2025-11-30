module "tf-yc-network" {
  source = "./modules/tf-yc-network"
}

module "tf-yc-instance" {
  source             = "./modules/tf-yc-instance"
  vm_zone            = var.zone
  vm_subnet_id       = module.tf-yc-network.yandex_vpc_subnets["${var.zone}"].subnet_id
  vm_network_interface_nat = true
}