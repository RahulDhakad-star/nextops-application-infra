variable "rg" {
  description = "Map of Azure Resource Groups for the target environment."
  type = map(object({
    rg_name     = string
    rg_location = string
  }))
}

variable "kv" {
  description = "Map of Azure Key Vaults and username/password secrets for the target environment."
  type = map(object({
    kv_name              = string
    resource_group_name  = string
    location             = string
    virtual_network_name = string
    subnet_name          = string
    allowed_ip_rules     = optional(list(string), [])
    usernames = map(object({
      secret_name = string
      value       = string
    }))
    passwords = map(object({
      secret_name = string
      length      = optional(number, 16)
    }))
  }))
}

variable "vnet" {
  description = "Map of Azure Virtual Networks for the target environment."
  type = map(object({
    vnet_name           = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "subnet" {
  description = "Map of Azure Subnets for the target environment."
  type = map(object({
    subnet_name          = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "pip" {
  description = "Map of optional Azure Public IPs for the target environment."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
  }))
  default = {}
}

variable "nsg" {
  description = "Map of Azure Network Security Groups and rules for the target environment."
  type = map(object({
    nsg_name             = string
    location             = string
    resource_group_name  = string
    subnet_name          = optional(string)
    virtual_network_name = optional(string)
    security_rules = map(object({
      name                  = string
      priority              = number
      port                  = string
      source_address_prefix = string
    }))
  }))
}

variable "nic" {
  description = "Map of Azure Network Interfaces for the target environment."
  type = map(object({
    nic_name             = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    public_ip_name       = optional(string)
    virtual_network_name = string
  }))
}

variable "vm" {
  description = "Map of Azure Linux Virtual Machines for the target environment."
  type = map(object({
    vm_name              = string
    resource_group_name  = string
    location             = string
    vm_size              = string
    virtual_network_name = string
    nic_name             = string
    nsg_name             = string
    key_vault_name       = string
    username_secret_name = string
    password_secret_name = string
  }))
}

variable "sql" {
  description = "Map of Azure PostgreSQL Flexible Servers for the target environment."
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

variable "lb" {
  description = "Map of Azure Standard Public Load Balancers for frontend VMs."
  type = map(object({
    lb_name             = string
    pip_name            = string
    resource_group_name = string
    location            = string
    nic_name            = string
    ip_config_name      = optional(string, "internal")
    frontend_port       = optional(number, 80)
    backend_port        = optional(number, 80)
  }))
  default = {}
}
