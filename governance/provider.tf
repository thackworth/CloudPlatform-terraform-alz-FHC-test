terraform {
  required_version = ">= 1.14.1"

  required_providers {
    alz = {
      source  = "azure/alz"
      version = ">= 0.20.1"
    }
    azapi = {
      source  = "azure/azapi"
      version = "~> 2.6.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.40.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.7.1"
    }
  }
}

provider "alz" {
  library_overwrite_enabled = true
  library_references = [
    {
      path = "platform/alz"
    #  ref  = "2025.09.3"
      ref  = "2026.01.2"
      # ref = "2026.04.0"
    },
    {
      custom_url = "${path.root}/lib"
    }
  ]
}

provider "azurerm" {
  subscription_id = "" # Management sub ID

  features {}
}
/*
provider "azurerm" {
  subscription_id = "41090ae8-f2db-4d2a-9190-2cb259a5758a" # security sub
  alias = "security"

  features {}
}
*/