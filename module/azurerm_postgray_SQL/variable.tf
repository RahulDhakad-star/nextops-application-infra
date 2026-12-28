variable "child-SQL" {
  description = "Map of Azure PostgreSQL Flexible Servers and databases to create using Key Vault credentials."
  type = map(object({
    server_name          = string
    resource_group_name  = string
    location             = string
    database_name        = string
    private_endpoint_loc = string
    virtual_network_name = string
    subnet_name          = string
    key_vault_name       = string
    username_secret_name = string
    password_secret_name = string
  }))
}
