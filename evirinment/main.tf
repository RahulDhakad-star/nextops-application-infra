module "rg" {
  source   = "../module/azurerm_rg"
  child-rg = var.rg
}

module "key_vault" {
  depends_on = [module.rg, module.subnet]
  source     = "../module/azurerm_key_vault"
  child-kv   = var.kv
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../module/azurerm_vnet"
  child-vnet = var.vnet
}

module "subnet" {
  depends_on   = [module.vnet]
  source       = "../module/azurerm_subnet"
  child-subnet = var.subnet
}

module "pips" {
  depends_on = [module.rg]
  source     = "../module/azuerm_pip"
  child-pip  = var.pip
}

module "nsg" {
  depends_on = [module.rg, module.subnet]
  source     = "../module/azurerm_nsg"
  child-nsg  = var.nsg
}

module "nic" {
  depends_on = [module.rg, module.subnet, module.pips]
  source     = "../module/azurerm_nic"
  child-nic  = var.nic
}

module "vms" {
  depends_on = [module.subnet, module.pips, module.nic, module.rg, module.nsg, module.key_vault]
  source     = "../module/azurerm_vm"
  child-vm   = var.vm
}

module "postgressql" {
  depends_on = [module.rg, module.subnet, module.key_vault]
  source     = "../module/azurerm_postgray_SQL"
  child-SQL  = var.sql
}

module "lb" {
  depends_on = [module.rg, module.nic, module.vms]
  source     = "../module/azurerm_lb"
  child-lb   = var.lb
}

output "frontend_public_ips" {
  description = "Public IP addresses of the frontend Load Balancers."
  value       = module.lb.public_ips
}
