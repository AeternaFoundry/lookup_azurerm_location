data "azurerm_location" "location_lookup" {
  for_each = var.location_lookup

  location = each.value.location
}

