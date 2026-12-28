locals {
  dns_zone_rgs = toset([for k, v in var.child-SQL : v.resource_group_name])
}

data "azurerm_virtual_network" "vnets" {
  for_each = var.child-SQL

  name                = each.value.virtual_network_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "subnets" {
  for_each = var.child-SQL

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_key_vault" "kvs" {
  for_each = var.child-SQL

  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "usernames" {
  for_each = var.child-SQL

  name         = each.value.username_secret_name
  key_vault_id = data.azurerm_key_vault.kvs[each.key].id
}

data "azurerm_key_vault_secret" "passwords" {
  for_each = var.child-SQL

  name         = each.value.password_secret_name
  key_vault_id = data.azurerm_key_vault.kvs[each.key].id
}

resource "azurerm_postgresql_flexible_server" "postgres" {
  for_each = var.child-SQL

  name                          = each.value.server_name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = "17"
  public_network_access_enabled = false
  administrator_login           = data.azurerm_key_vault_secret.usernames[each.key].value
  administrator_password        = data.azurerm_key_vault_secret.passwords[each.key].value
  zone                          = "1"
  geo_redundant_backup_enabled  = true

  storage_mb   = 32768
  storage_tier = "P4"

  sku_name = "B_Standard_B1ms"
}

resource "azurerm_postgresql_flexible_server_database" "db" {
  for_each = var.child-SQL

  name      = each.value.database_name
  server_id = azurerm_postgresql_flexible_server.postgres[each.key].id
  collation = "en_US.utf8"
  charset   = "UTF8"
}

resource "azurerm_postgresql_flexible_server_configuration" "log_connections" {
  for_each = var.child-SQL

  name      = "log_connections"
  server_id = azurerm_postgresql_flexible_server.postgres[each.key].id
  value     = "on"
}

resource "azurerm_postgresql_flexible_server_configuration" "connection_throttle" {
  for_each = var.child-SQL

  name       = "connection_throttle.enable"
  server_id  = azurerm_postgresql_flexible_server.postgres[each.key].id
  value      = "on"
  depends_on = [azurerm_postgresql_flexible_server_configuration.log_connections]
}

resource "azurerm_postgresql_flexible_server_configuration" "log_checkpoints" {
  for_each = var.child-SQL

  name       = "log_checkpoints"
  server_id  = azurerm_postgresql_flexible_server.postgres[each.key].id
  value      = "on"
  depends_on = [azurerm_postgresql_flexible_server_configuration.connection_throttle]
}

resource "azurerm_private_dns_zone" "postgres" {
  for_each = local.dns_zone_rgs

  name                = "privatelink.postgres.database.azure.com"
  resource_group_name = each.value
}

resource "azurerm_private_dns_zone_virtual_network_link" "postgres" {
  for_each = var.child-SQL

  name                = "${each.value.server_name}-dns-link"
  private_dns_zone_id = azurerm_private_dns_zone.postgres[each.value.resource_group_name].id
  virtual_network_id  = data.azurerm_virtual_network.vnets[each.key].id
}

resource "azurerm_private_endpoint" "postgres" {
  for_each = var.child-SQL

  name                = "pe-${each.value.server_name}"
  location            = each.value.private_endpoint_loc
  resource_group_name = each.value.resource_group_name
  subnet_id           = data.azurerm_subnet.subnets[each.key].id

  private_service_connection {
    name                           = "psc-${each.value.server_name}"
    private_connection_resource_id = azurerm_postgresql_flexible_server.postgres[each.key].id
    subresource_names              = ["postgresqlServer"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dns-zone-group-${each.value.server_name}"
    private_dns_zone_ids = [azurerm_private_dns_zone.postgres[each.value.resource_group_name].id]
  }

  depends_on = [azurerm_private_dns_zone_virtual_network_link.postgres]
}
