output "public_ips" {
  description = "Map of Load Balancer keys to their public IP addresses."
  value       = { for k, v in azurerm_public_ip.lb_pip : k => v.ip_address }
}
