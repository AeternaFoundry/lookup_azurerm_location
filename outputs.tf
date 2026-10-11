output "location_lookup_id" {
  description = "Map of id values across all location_lookup, keyed the same as var.location_lookup"
  value       = { for k, v in data.azurerm_location.location_lookup : k => v.id if v.id != null && length(v.id) > 0 }
}
output "location_lookup_display_name" {
  description = "Map of display_name values across all location_lookup, keyed the same as var.location_lookup"
  value       = { for k, v in data.azurerm_location.location_lookup : k => v.display_name if v.display_name != null && length(v.display_name) > 0 }
}
output "location_lookup_location" {
  description = "Map of location values across all location_lookup, keyed the same as var.location_lookup"
  value       = { for k, v in data.azurerm_location.location_lookup : k => v.location if v.location != null && length(v.location) > 0 }
}
output "location_lookup_zone_mappings" {
  description = "Map of zone_mappings values across all location_lookup, keyed the same as var.location_lookup"
  value       = { for k, v in data.azurerm_location.location_lookup : k => v.zone_mappings if v.zone_mappings != null && length(v.zone_mappings) > 0 }
}

