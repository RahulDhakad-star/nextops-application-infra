data "azurerm_network_interface" "nics" {
  for_each = var.child-lb

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_public_ip" "lb_pip" {
  for_each = var.child-lb

  name                = each.value.pip_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_lb" "lbs" {
  for_each = var.child-lb

  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = azurerm_public_ip.lb_pip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "bep" {
  for_each = var.child-lb

  name            = "${each.value.lb_name}-backend-pool"
  loadbalancer_id = azurerm_lb.lbs[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "assoc" {
  for_each = var.child-lb

  network_interface_id    = data.azurerm_network_interface.nics[each.key].id
  ip_configuration_name   = each.value.ip_config_name
  backend_address_pool_id = azurerm_lb_backend_address_pool.bep[each.key].id
}

resource "azurerm_lb_probe" "probe" {
  for_each = var.child-lb

  name            = "${each.value.lb_name}-http-probe"
  loadbalancer_id = azurerm_lb.lbs[each.key].id
  protocol        = "Tcp"
  port            = each.value.backend_port
}

resource "azurerm_lb_rule" "rule" {
  for_each = var.child-lb

  name                           = "${each.value.lb_name}-http-rule"
  loadbalancer_id                = azurerm_lb.lbs[each.key].id
  protocol                       = "Tcp"
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = "frontend-ip"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.bep[each.key].id]
  probe_id                       = azurerm_lb_probe.probe[each.key].id
  disable_outbound_snat          = false
}
