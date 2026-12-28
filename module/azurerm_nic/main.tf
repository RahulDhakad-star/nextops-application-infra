resource "azurerm_network_interface" "nics" {
  for_each = var.child-nic

  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnets[each.key].id
    public_ip_address_id          = each.value.public_ip_name != null ? data.azurerm_public_ip.pips[each.key].id : null
    private_ip_address_allocation = "Dynamic"
  }
}
