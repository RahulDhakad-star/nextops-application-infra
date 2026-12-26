dev-rg = {
  rg1 = {
    rg_name     = "nextops-rg"
    rg_location = "Central India"
  }
}

dev-vnet = {
  vnet1 = {
    vnet_name           = "nextops-vnet"
    location            = "Central India"
    resource_group_name = "nextops-rg"
    address_space       = ["10.20.0.0/16"]
  }
}

dev-subnet = {
  subnet1 = {
    subnet_name          = "frontend-subnet"
    resource_group_name  = "nextops-rg"
    virtual_network_name = "nextops-vnet"
    address_prefixes     = ["10.20.1.0/24"]
  }
  subnet2 = {
    subnet_name          = "backend-subnet"
    resource_group_name  = "nextops-rg"
    virtual_network_name = "nextops-vnet"
    address_prefixes     = ["10.20.2.0/24"]
  }
  # subnet3 = {
  #   subnet_name          = "database-subnet-axion"
  #   resource_group_name  = "nextops-rg"
  #   virtual_network_name = "nextops-vnet"
  #   address_prefixes     = ["10.0.3.0/24"]
  # }
}

dev-pip = {
  pip1 = {
    name                = "pip-frontend-nestops"
    resource_group_name = "nextops-rg"
    location            = "Central India"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "pip-backend-nextops"
    resource_group_name = "nextops-rg"
    location            = "Central India"
    allocation_method   = "Static"
  }
  # pip3 = {
  #   name                = "pip-database-axion"
  #   resource_group_name = "nextops-rg"
  #   location            = "Central India"
  #   allocation_method   = "Static"
  # }
}

dev-nsg = {
  nsg1 = {
    nsg_name            = "nsg-frontend-vm"
    location            = "Central India"
    resource_group_name = "nextops-rg"
  }
  nsg2 = {
    nsg_name            = "nsg-backend-vm"
    location            = "Central India"
    resource_group_name = "nextops-rg"
  }

  # nsg3 = {
  #   nsg_name            = "nsg-database-vm-axion"
  #   location            = "Central India"
  #   resource_group_name = "nextops-rg"
  # }
}

dev-nic = {
  nic1 = {
    nic_name             = "nic-frontend"
    location             = "Central India"
    resource_group_name  = "nextops-rg"
    subnet_name          = "frontend-subnet"
    public_ip_name       = "pip-frontend-nestops"
    virtual_network_name = "nextops-vnet"
  }
  nic2 = {
    nic_name             = "nic-backend"
    location             = "Central India"
    resource_group_name  = "nextops-rg"
    subnet_name          = "backend-subnet"
    public_ip_name       = "pip-backend-nextops"
    virtual_network_name = "nextops-vnet"
  }
  # nic3 = {
  #   nic_name             = "nic-database-vm-axion"
  #   location             = "Central India"
  #   resource_group_name  = "nextops-rg"
  #   subnet_name          = "database-subnet-axion"
  #   public_ip_name       = "pip-database-axion"
  #   virtual_network_name = "nextops-vnet"
  # }
}

dev-vm = {
  vm1 = {
    vm_name              = "frontend-vm"
    resource_group_name  = "nextops-rg"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "axionrahul"
    admin_password       = "Axion@332"
    virtual_network_name = "nextops-vnet"
    nic_name             = "nic-frontend"
    nsg_name             = "nsg-frontend-vm"



  }
  vm2 = {
    vm_name              = "backend-vm"
    resource_group_name  = "nextops-rg"
    location             = "Central India"
    vm_size              = "Standard_B2ls_v2"
    admin_username       = "axionrahul"
    admin_password       = "Axion@332"
    nic_name             = "nic-backend"
    virtual_network_name = "nextops-vnet"
    nsg_name             = "nsg-backend-vm"
  }
  # vm3 = {
  #   vm_name              = "database-vm-axion"
  #   resource_group_name  = "nextops-rg"
  #   location             = "Central India"
  #   vm_size              = "Standard_B2ats_v2"
  #   admin_username       = "axionrahul"
  #   admin_password       = "Axion@332"
  #   nic_name             = "nic-database-vm-axion"
  #   virtual_network_name = "nextops-vnet"
  #   nsg_name             = "nsg-database-vm-axion"
  # }
}

dev-SQL = {
  pgsql1 = {
    server_name            = "pgsql-nexops"
    resource_group_name    = "nextops-rg"
    location               = "Canada Central"
    administrator_login    = "nextopsrahul"
    administrator_password = "Nextops@332"
    database_name          = "nextopsdb"
  }
}
