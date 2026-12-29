output "id" {
  description = "Id of the resource group."
  value       = azurerm_resource_group.this.id
}

output "name" {
  description = "Name of the resource group."
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "Location of the resource group."
  value       = azurerm_resource_group.this.location
}
