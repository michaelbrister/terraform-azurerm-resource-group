provider "azurerm" {
  features {}
}

module "resource_group" {
  source      = "../.."
  workload    = "orders"
  environment = "dev"
  location    = "eastus"
}
