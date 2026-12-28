data "azurerm_subnet" "subnets" {
  for_each = {
    for k, v in var.child-nsg : k => v
    if v.subnet_name != null && v.virtual_network_name != null
  }

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

resource "azurerm_network_security_group" "nsgs" {
  for_each = var.child-nsg

  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "security_rule" {
    for_each = each.value.security_rules

    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = security_rule.value.port
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = "*"
    }
  }
}

resource "azurerm_subnet_network_security_group_association" "associations" {
  for_each = {
    for k, v in var.child-nsg : k => v
    if v.subnet_name != null && v.virtual_network_name != null
  }

  subnet_id                 = data.azurerm_subnet.subnets[each.key].id
  network_security_group_id = azurerm_network_security_group.nsgs[each.key].id
}
