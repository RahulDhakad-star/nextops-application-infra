variable "child-vnet" {
  description = "Map of Azure Virtual Networks to create."
  type = map(object({
    vnet_name           = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
