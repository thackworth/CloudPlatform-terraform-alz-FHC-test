terraform {
  required_version = ">= 1.14.1"

  required_providers {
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

provider "azurerm" {
  subscription_id = "67e2ebcd-520f-4dc4-a977-79e1223e176b" // Identity

  features {}
}