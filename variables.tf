variable "location_lookup" {
  description = <<EOT
Map of location_lookup, attributes below
Required:
    - location
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.location_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

