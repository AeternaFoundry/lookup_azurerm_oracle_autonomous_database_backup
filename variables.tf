variable "oracle_autonomous_database_backup_lookup" {
  description = <<EOT
Map of oracle_autonomous_database_backup_lookup, attributes below
Required:
    - autonomous_database_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    autonomous_database_id = string
    name                   = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_autonomous_database_backup_lookup : (
        (can(regex("^\\p{L}", v.name))) && (can(regex("^[\\p{L}\\p{N}]*$", v.name))) && (length(v.name) >= 0 && length(v.name) <= 30)
      )
    ])
    error_message = "all of: must start with a letter; must contain only letters and numbers; must be between 0 and 30 characters"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

