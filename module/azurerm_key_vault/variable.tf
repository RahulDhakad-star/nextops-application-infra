variable "child-kv" {
  description = "Map of Azure Key Vaults and the username/password secret pairs to generate and store."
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
