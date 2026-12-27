dev-rg = {
  rg1 = {
    rg_name     = "nextops-rg-dev"
    rg_location = "Central India"
  }
}

dev-vnet = {
  vnet1 = {
    vnet_name           = "nextops-vnet-dev"
    location            = "Central India"
    resource_group_name = "nextops-rg-dev"
    address_space       = ["10.20.0.0/16"]
  }
}

dev-subnet = {
  subnet1 = {
    subnet_name          = "frontend-subnet-dev"
    resource_group_name  = "nextops-rg-dev"
    virtual_network_name = "nextops-vnet-dev"
    address_prefixes     = ["10.20.1.0/24"]
  }
  subnet2 = {
    subnet_name          = "backend-subnet-dev"
    resource_group_name  = "nextops-rg-dev"
    virtual_network_name = "nextops-vnet-dev"
    address_prefixes     = ["10.20.2.0/24"]
  }
  
}

dev-pip = {
  pip1 = {
    name                = "pip-frontend-nextops-dev"
    resource_group_name = "nextops-rg-dev"
    location            = "Central India"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "pip-backend-nextops-dev"
    resource_group_name = "nextops-rg-dev"
    location            = "Central India"
    allocation_method   = "Static"
  }
  
}


dev-nsg = {
  nsg1 = {
    nsg_name            = "nsg-frontend-vm-dev"
    location            = "Central India"
    resource_group_name = "nextops-rg-dev"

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
    nsg_name            = "nsg-backend-vm-dev"
    location            = "Central India"
    resource_group_name = "nextops-rg-dev"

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


dev-nic = {
  nic1 = {
    nic_name             = "nic-frontend-dev"
    location             = "Central India"
    resource_group_name  = "nextops-rg-dev"
    subnet_name          = "frontend-subnet-dev"
    public_ip_name       = "pip-frontend-nextops-dev"
    virtual_network_name = "nextops-vnet-dev"
  }
  nic2 = {
    nic_name             = "nic-backend-dev"
    location             = "Central India"
    resource_group_name  = "nextops-rg-dev"
    subnet_name          = "backend-subnet-dev"
    public_ip_name       = "pip-backend-nextops-dev"
    virtual_network_name = "nextops-vnet-dev"
  }
  # nic3 = {
  #   nic_name             = "nic-database-vm-axion"
  #   location             = "Central India"
  #   resource_group_name  = "nextops-rg-dev"
  #   subnet_name          = "database-subnet-axion"
  #   public_ip_name       = "pip-database-axion"
  #   virtual_network_name = "nextops-vnet-dev"
  # }
}

dev-vm = {
  vm1 = {
    vm_name              = "frontend-vm-dev"
    resource_group_name  = "nextops-rg-dev"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "nextopsfrontend"
    admin_password       = "Devops@332"
    virtual_network_name = "nextops-vnet-dev"
    nic_name             = "nic-frontend-dev"
    nsg_name             = "nsg-frontend-vm-dev"



  }
  vm2 = {
    vm_name              = "backend-vm-dev"
    resource_group_name  = "nextops-rg-dev"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "nextopsbackend"
    admin_password       = "Devops@332"
    nic_name             = "nic-backend-dev"
    virtual_network_name = "nextops-vnet-dev"
    nsg_name             = "nsg-backend-vm-dev"
  }
  
}

dev-SQL = {
  pgsql1 = {
    server_name            = "pgsql-nextops-dev"
    resource_group_name    = "nextops-rg-dev"
    location               = "Canada Central"
    administrator_login    = "nextopsrahul"
    administrator_password = "Nextops@332"
    database_name          = "nextopsdb"
  }
}
