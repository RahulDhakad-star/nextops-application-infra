terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.7.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
  backend "azurerm" {
    resource_group_name  = "storage-rg"
    storage_account_name = "nestopsstorage332"
    container_name       = "nextopscontainer"
    key                  = "nextops-test.tfstate"
  }
}

provider "azurerm" {
  features {}
}
