variable "location_lookup" {
  description = <<EOT
Map of location_lookup, attributes below
Required:
    - location
EOT

  type = map(object({
    location = string
  }))
}

