variable "athena_capacity_reservations" {
  description = <<EOT
Map of athena_capacity_reservations, attributes below
Required:
    - name
    - target_dpus
Optional:
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    name        = string
    target_dpus = number
    region      = optional(string)
    tags        = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

