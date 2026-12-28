rg = {
  rg1 = {
    rg_name     = "nextops-rg-test"
    rg_location = "Central India"
  }
}

kv = {
  kv1 = {
    kv_name              = "kv-nextops-test-01"
    resource_group_name  = "nextops-rg-test"
    location             = "Central India"
    virtual_network_name = "nextops-vnet-test"
    subnet_name          = "private-endpoint-subnet-test"
    allowed_ip_rules     = ["122.168.245.65/32"]

    usernames = {
      frontend_vm = {
        secret_name = "frontend-vm-username"
        value       = "nextopsfrontend"
      }
      backend_vm = {
        secret_name = "backend-vm-username"
        value       = "nextopsbackend"
      }
      pgsql = {
        secret_name = "pgsql-admin-username"
        value       = "nextopsrahul"
      }
    }

    passwords = {
      frontend_vm = {
        secret_name = "frontend-vm-password"
        length      = 16
      }
      backend_vm = {
        secret_name = "backend-vm-password"
        length      = 16
      }
      pgsql = {
        secret_name = "pgsql-admin-password"
        length      = 20
      }
    }
  }
}

vnet = {
  vnet1 = {
    vnet_name           = "nextops-vnet-test"
    location            = "Central India"
    resource_group_name = "nextops-rg-test"
    address_space       = ["10.20.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    subnet_name          = "frontend-subnet-test"
    resource_group_name  = "nextops-rg-test"
    virtual_network_name = "nextops-vnet-test"
    address_prefixes     = ["10.20.1.0/24"]
  }
  subnet2 = {
    subnet_name          = "backend-subnet-test"
    resource_group_name  = "nextops-rg-test"
    virtual_network_name = "nextops-vnet-test"
    address_prefixes     = ["10.20.2.0/24"]
  }
  subnet3 = {
    subnet_name          = "private-endpoint-subnet-test"
    resource_group_name  = "nextops-rg-test"
    virtual_network_name = "nextops-vnet-test"
    address_prefixes     = ["10.20.3.0/24"]
  }
}

pip = {}

nsg = {
  nsg1 = {
    nsg_name             = "nsg-frontend-vm-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "frontend-subnet-test"
    virtual_network_name = "nextops-vnet-test"

    security_rules = {
      http = {
        name                  = "allow-http"
        priority              = 100
        port                  = "80"
        source_address_prefix = "122.168.245.65/32"
      }

      ssh = {
        name                  = "allow-ssh"
        priority              = 110
        port                  = "22"
        source_address_prefix = "122.168.245.65/32"
      }

      lb_probe = {
        name                  = "allow-azure-lb-probe"
        priority              = 120
        port                  = "80"
        source_address_prefix = "AzureLoadBalancer"
      }
    }
  }

  nsg2 = {
    nsg_name             = "nsg-backend-vm-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "backend-subnet-test"
    virtual_network_name = "nextops-vnet-test"

    security_rules = {
      ssh = {
        name                  = "allow-ssh"
        priority              = 100
        port                  = "22"
        source_address_prefix = "122.168.245.65/32"
      }

      application = {
        name                  = "allow-app-8000"
        priority              = 110
        port                  = "8000"
        source_address_prefix = "10.20.1.0/24"
      }
    }
  }

  nsg3 = {
    nsg_name             = "nsg-private-endpoint-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "private-endpoint-subnet-test"
    virtual_network_name = "nextops-vnet-test"

    security_rules = {
      postgres = {
        name                  = "allow-postgres-from-backend"
        priority              = 100
        port                  = "5432"
        source_address_prefix = "10.20.2.0/24"
      }
    }
  }
}

nic = {
  nic1 = {
    nic_name             = "nic-frontend-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "frontend-subnet-test"
    virtual_network_name = "nextops-vnet-test"
  }
  nic2 = {
    nic_name             = "nic-backend-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "backend-subnet-test"
    virtual_network_name = "nextops-vnet-test"
  }
}

vm = {
  vm1 = {
    vm_name              = "frontend-vm-test"
    resource_group_name  = "nextops-rg-test"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    virtual_network_name = "nextops-vnet-test"
    nic_name             = "nic-frontend-test"
    nsg_name             = "nsg-frontend-vm-test"
    key_vault_name       = "kv-nextops-test-01"
    username_secret_name = "frontend-vm-username"
    password_secret_name = "frontend-vm-password"
  }
  vm2 = {
    vm_name              = "backend-vm-test"
    resource_group_name  = "nextops-rg-test"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    virtual_network_name = "nextops-vnet-test"
    nic_name             = "nic-backend-test"
    nsg_name             = "nsg-backend-vm-test"
    key_vault_name       = "kv-nextops-test-01"
    username_secret_name = "backend-vm-username"
    password_secret_name = "backend-vm-password"
  }
}

sql = {
  pgsql1 = {
    server_name          = "pgsql-nextops-test"
    resource_group_name  = "nextops-rg-test"
    location             = "Canada Central"
    database_name        = "nextopsdb"
    private_endpoint_loc = "Central India"
    virtual_network_name = "nextops-vnet-test"
    subnet_name          = "private-endpoint-subnet-test"
    key_vault_name       = "kv-nextops-test-01"
    username_secret_name = "pgsql-admin-username"
    password_secret_name = "pgsql-admin-password"
  }
}

lb = {
  lb1 = {
    lb_name             = "lb-frontend-test"
    pip_name            = "pip-lb-frontend-test"
    resource_group_name = "nextops-rg-test"
    location            = "Central India"
    nic_name            = "nic-frontend-test"
  }
}
