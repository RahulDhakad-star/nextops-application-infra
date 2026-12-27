test-rg = {
  rg1 = {
    rg_name     = "nextops-rg-test"
    rg_location = "Central India"
  }
}

test-vnet = {
  vnet1 = {
    vnet_name           = "nextops-vnet-test"
    location            = "Central India"
    resource_group_name = "nextops-rg-test"
    address_space       = ["10.20.0.0/16"]
  }
}

test-subnet = {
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
  
}

test-pip = {
  pip1 = {
    name                = "pip-frontend-nextops-test"
    resource_group_name = "nextops-rg-test"
    location            = "Central India"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "pip-backend-nextops-test"
    resource_group_name = "nextops-rg-test"
    location            = "Central India"
    allocation_method   = "Static"
  }
  
}


test-nsg = {
  nsg1 = {
    nsg_name            = "nsg-frontend-vm-test"
    location            = "Central India"
    resource_group_name = "nextops-rg-test"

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
    nsg_name            = "nsg-backend-vm-test"
    location            = "Central India"
    resource_group_name = "nextops-rg-test"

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


test-nic = {
  nic1 = {
    nic_name             = "nic-frontend-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "frontend-subnet-test"
    public_ip_name       = "pip-frontend-nextops-test"
    virtual_network_name = "nextops-vnet-test"
  }
  nic2 = {
    nic_name             = "nic-backend-test"
    location             = "Central India"
    resource_group_name  = "nextops-rg-test"
    subnet_name          = "backend-subnet-test"
    public_ip_name       = "pip-backend-nextops-test"
    virtual_network_name = "nextops-vnet-test"
  }
  # nic3 = {
  #   nic_name             = "nic-database-vm-axion"
  #   location             = "Central India"
  #   resource_group_name  = "nextops-rg-test"
  #   subnet_name          = "database-subnet-axion"
  #   public_ip_name       = "pip-database-axion"
  #   virtual_network_name = "nextops-vnet-test"
  # }
}

test-vm = {
  vm1 = {
    vm_name              = "frontend-vm-test"
    resource_group_name  = "nextops-rg-test"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "nextopsfrontend"
    admin_password       = "Devops@332"
    virtual_network_name = "nextops-vnet-test"
    nic_name             = "nic-frontend-test"
    nsg_name             = "nsg-frontend-vm-test"



  }
  vm2 = {
    vm_name              = "backend-vm-test"
    resource_group_name  = "nextops-rg-test"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "nextopsbackend"
    admin_password       = "Devops@332"
    nic_name             = "nic-backend-test"
    virtual_network_name = "nextops-vnet-test"
    nsg_name             = "nsg-backend-vm-test"
  }
  
}

test-SQL = {
  pgsql1 = {
    server_name            = "pgsql-nextops-test"
    resource_group_name    = "nextops-rg-test"
    location               = "Canada Central"
    administrator_login    = "nextopsrahul"
    administrator_password = "Nextops@332"
    database_name          = "nextopsdb"
  }
}
