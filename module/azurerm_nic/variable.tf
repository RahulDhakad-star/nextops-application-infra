variable "child-nic" {
  description = "Map of Azure Network Interfaces to create."
  type = map(object({
    nic_name             = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    public_ip_name       = optional(string)
    virtual_network_name = string
  }))
}
