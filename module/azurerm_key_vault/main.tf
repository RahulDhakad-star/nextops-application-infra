data "azurerm_client_config" "current" {}

data "azurerm_virtual_network" "vnets" {
  for_each = var.child-kv

  name                = each.value.virtual_network_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "subnets" {
  for_each = var.child-kv

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

locals {
  dns_zone_rgs = toset([for k, v in var.child-kv : v.resource_group_name])

  username_secrets = merge([
    for kv_key, kv in var.child-kv : {
      for s_key, s in kv.usernames : "${kv_key}-${s_key}" => {
        kv_key      = kv_key
        secret_name = s.secret_name
        value       = s.value
      }
    }
  ]...)

  password_secrets = merge([
    for kv_key, kv in var.child-kv : {
      for s_key, s in kv.passwords : "${kv_key}-${s_key}" => {
        kv_key      = kv_key
        secret_name = s.secret_name
        length      = s.length
      }
    }
  ]...)
}

resource "azurerm_key_vault" "kvs" {
  for_each = var.child-kv

  name                       = each.value.kv_name
  location                   = each.value.location
  resource_group_name        = each.value.resource_group_name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = true
  rbac_authorization_enabled = true

  network_acls {
    default_action = "Deny"
    bypass         = "AzureServices"
    ip_rules       = each.value.allowed_ip_rules
  }
}

resource "azurerm_private_dns_zone" "kv" {
  for_each = local.dns_zone_rgs

  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = each.value
}

resource "azurerm_private_dns_zone_virtual_network_link" "kv" {
  for_each = var.child-kv

  name                = "${each.value.kv_name}-dns-link"
  private_dns_zone_id = azurerm_private_dns_zone.kv[each.value.resource_group_name].id
  virtual_network_id  = data.azurerm_virtual_network.vnets[each.key].id
}

resource "azurerm_private_endpoint" "kv" {
  for_each = var.child-kv

  name                = "pe-${each.value.kv_name}"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  subnet_id           = data.azurerm_subnet.subnets[each.key].id

  private_service_connection {
    name                           = "psc-${each.value.kv_name}"
    private_connection_resource_id = azurerm_key_vault.kvs[each.key].id
    subresource_names              = ["vault"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dns-zone-group-${each.value.kv_name}"
    private_dns_zone_ids = [azurerm_private_dns_zone.kv[each.value.resource_group_name].id]
  }

  depends_on = [azurerm_private_dns_zone_virtual_network_link.kv]
}

resource "azurerm_role_assignment" "kv_secrets_officer" {
  for_each = var.child-kv

  scope                = azurerm_key_vault.kvs[each.key].id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}

resource "random_password" "generated" {
  for_each = local.password_secrets

  length           = each.value.length
  special          = true
  override_special = "!@#$%^&*()-_=+[]"
  min_lower        = 2
  min_upper        = 2
  min_numeric      = 2
  min_special      = 2
}

resource "azurerm_key_vault_secret" "usernames" {
  for_each = local.username_secrets

  name            = each.value.secret_name
  value           = each.value.value
  key_vault_id    = azurerm_key_vault.kvs[each.value.kv_key].id
  content_type    = "username"
  expiration_date = "2028-12-31T00:00:00Z"

  depends_on = [azurerm_role_assignment.kv_secrets_officer]
}

resource "azurerm_key_vault_secret" "passwords" {
  for_each = local.password_secrets

  name            = each.value.secret_name
  value           = random_password.generated[each.key].result
  key_vault_id    = azurerm_key_vault.kvs[each.value.kv_key].id
  content_type    = "password"
  expiration_date = "2028-12-31T00:00:00Z"

  depends_on = [azurerm_role_assignment.kv_secrets_officer]
}
