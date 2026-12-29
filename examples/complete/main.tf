provider "azurerm" {
  features {}
}

module "resource_group" {
  source         = "../.."
  workload       = "orders"
  environment    = "dev"
  location_short = "eus"
  instance       = "01"
  location       = "eastus"
  tags           = { ManagedBy = "platform" }
}
