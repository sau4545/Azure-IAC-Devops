# Terraform Block
terraform {
  required_version = ">= 1.0.0"
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = ">= 2.0" 
    }
  }
  
backend "azurerm" {
      # resource_group_name  = "rg-dev-app01"
      # storage_account_name = "stdevapp01"
      # container_name       = "tfstate-dev"
      # key                  = "terraform.tfstate"
    }

  }

    

provider "azurerm" {
  features {}
  subscription_id = "c9368fe1-da06-49b1-a00e-8bff3059423c"
}