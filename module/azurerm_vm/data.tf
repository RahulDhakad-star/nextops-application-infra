data "azurerm_network_interface" "nics" {
  for_each = var.child-vm

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_network_security_group" "nsgs" {
  for_each = var.child-vm

  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault" "kvs" {
  for_each = var.child-vm

  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "usernames" {
  for_each = var.child-vm

  name         = each.value.username_secret_name
  key_vault_id = data.azurerm_key_vault.kvs[each.key].id
}

data "azurerm_key_vault_secret" "passwords" {
  for_each = var.child-vm

  name         = each.value.password_secret_name
  key_vault_id = data.azurerm_key_vault.kvs[each.key].id
}
