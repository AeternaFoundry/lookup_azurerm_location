data "azurerm_location" "location_lookup" {
  for_each = var.location_lookup

  location = each.value.location

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

