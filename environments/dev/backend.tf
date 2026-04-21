terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tf-state"
    storage_account_name = "sttfstatetest4567"
    container_name       = "tfstate"
    key                  = "platform.tfstate"
  }
}