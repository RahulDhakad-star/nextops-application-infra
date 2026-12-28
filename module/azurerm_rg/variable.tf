variable "child-rg" {
  description = "Map of Azure Resource Groups to create."
  type = map(object({
    rg_name     = string
    rg_location = string
  }))
}
