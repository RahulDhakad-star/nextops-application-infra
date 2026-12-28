resource "azurerm_network_interface_security_group_association" "nsg-nic-associations" {
  for_each = var.child-vm

  network_interface_id      = data.azurerm_network_interface.nics[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsgs[each.key].id
}

resource "azurerm_linux_virtual_machine" "vms" {
  for_each = var.child-vm

  name                            = each.value.vm_name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.vm_size
  admin_username                  = data.azurerm_key_vault_secret.usernames[each.key].value
  admin_password                  = data.azurerm_key_vault_secret.passwords[each.key].value
  network_interface_ids           = [data.azurerm_network_interface.nics[each.key].id]
  disable_password_authentication = false
  allow_extension_operations      = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  custom_data = base64encode(<<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx

    echo "<h1>Welcome to ${each.value.vm_name}</h1>" > /var/www/html/index.html
  EOF
  )
}
