prod-rg = {
  rg1 = {
    rg_name     = "nextops-rg-prod"
    rg_location = "Central India"
  }
}

prod-vnet = {
  vnet1 = {
    vnet_name           = "nextops-vnet-prod"
    location            = "Central India"
    resource_group_name = "nextops-rg-prod"
    address_space       = ["10.20.0.0/16"]
  }
}

prod-subnet = {
  subnet1 = {
    subnet_name          = "frontend-subnet-prod"
    resource_group_name  = "nextops-rg-prod"
    virtual_network_name = "nextops-vnet-prod"
    address_prefixes     = ["10.20.1.0/24"]
  }
  subnet2 = {
    subnet_name          = "backend-subnet-prod"
    resource_group_name  = "nextops-rg-prod"
    virtual_network_name = "nextops-vnet-prod"
    address_prefixes     = ["10.20.2.0/24"]
  }
  
}

prod-pip = {
  pip1 = {
    name                = "pip-frontend-nextops-prod"
    resource_group_name = "nextops-rg-prod"
    location            = "Central India"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "pip-backend-nextops-prod"
    resource_group_name = "nextops-rg-prod"
    location            = "Central India"
    allocation_method   = "Static"
  }
  
}


prod-nsg = {
  nsg1 = {
    nsg_name            = "nsg-frontend-vm-prod"
    location            = "Central India"
    resource_group_name = "nextops-rg-prod"

    security_rules = {
      http = {
        name                  = "allow-http"
        priority              = 100
        port                  = "80"
        source_address_prefix = "*"
      }

      ssh = {
        name                  = "allow-ssh"
        priority              = 110
        port                  = "22"
        source_address_prefix = "122.168.245.65/32"
      }
    }
  }

  nsg2 = {
    nsg_name            = "nsg-backend-vm-prod"
    location            = "Central India"
    resource_group_name = "nextops-rg-prod"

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
}


prod-nic = {
  nic1 = {
    nic_name             = "nic-frontend-prod"
    location             = "Central India"
    resource_group_name  = "nextops-rg-prod"
    subnet_name          = "frontend-subnet-prod"
    public_ip_name       = "pip-frontend-nextops-prod"
    virtual_network_name = "nextops-vnet-prod"
  }
  nic2 = {
    nic_name             = "nic-backend-prod"
    location             = "Central India"
    resource_group_name  = "nextops-rg-prod"
    subnet_name          = "backend-subnet-prod"
    public_ip_name       = "pip-backend-nextops-prod"
    virtual_network_name = "nextops-vnet-prod"
  }
  # nic3 = {
  #   nic_name             = "nic-database-vm-axion"
  #   location             = "Central India"
  #   resource_group_name  = "nextops-rg-prod"
  #   subnet_name          = "database-subnet-axion"
  #   public_ip_name       = "pip-database-axion"
  #   virtual_network_name = "nextops-vnet-prod"
  # }
}

prod-vm = {
  vm1 = {
    vm_name              = "frontend-vm-prod"
    resource_group_name  = "nextops-rg-prod"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "nextopsfrontend"
    admin_password       = "Devops@332"
    virtual_network_name = "nextops-vnet-prod"
    nic_name             = "nic-frontend-prod"
    nsg_name             = "nsg-frontend-vm-prod"



  }
  vm2 = {
    vm_name              = "backend-vm-prod"
    resource_group_name  = "nextops-rg-prod"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "nextopsbackend"
    admin_password       = "Devops@332"
    nic_name             = "nic-backend-prod"
    virtual_network_name = "nextops-vnet-prod"
    nsg_name             = "nsg-backend-vm-prod"
  }
  
}

prod-SQL = {
  pgsql1 = {
    server_name            = "pgsql-nextops-prod"
    resource_group_name    = "nextops-rg-prod"
    location               = "Canada Central"
    administrator_login    = "nextopsrahul"
    administrator_password = "Nextops@332"
    database_name          = "nextopsdb"
  }
}
