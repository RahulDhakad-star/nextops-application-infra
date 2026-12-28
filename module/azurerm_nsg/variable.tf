variable "child-nsg" {
  description = "Map of Azure Network Security Groups and their security rules."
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
