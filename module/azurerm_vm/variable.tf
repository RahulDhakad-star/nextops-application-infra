variable "child-vm" {
  description = "Map of Azure Linux Virtual Machines to create using Key Vault credentials."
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
