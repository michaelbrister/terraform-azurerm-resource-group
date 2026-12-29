mock_provider "azurerm" {}

variables {
  workload       = "Orders"
  environment    = "dev"
  location_short = "eus"
  instance       = "01"
  location       = "eastus"
  tags           = { ManagedBy = "platform" }
}

run "resolved_name" {
  command = plan
  assert {
    condition     = output.name == "rg-orders-dev-eus-01"
    error_message = "Failed resolved name check."
  }
}

run "resource_group_settings" {
  command = plan
  assert {
    condition     = azurerm_resource_group.this.location == "eastus" && azurerm_resource_group.this.tags["Environment"] == "dev"
    error_message = "Failed resource group settings check."
  }
}
