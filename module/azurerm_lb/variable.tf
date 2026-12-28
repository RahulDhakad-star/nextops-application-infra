variable "child-lb" {
  description = "Map of Azure Standard Public Load Balancers targeting frontend NICs."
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
}
