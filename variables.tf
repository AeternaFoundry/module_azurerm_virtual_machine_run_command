variable "virtual_machine_run_commands" {
  description = <<EOT
Map of virtual_machine_run_commands, attributes below
Required:
    - location
    - name
    - virtual_machine_id
    - source (block):
        - command_id (optional)
        - script (optional)
        - script_uri (optional)
        - script_uri_managed_identity (optional, block):
            - client_id (optional)
            - object_id (optional)
Optional:
    - error_blob_uri
    - output_blob_uri
    - run_as_password
    - run_as_password_key_vault_id (with run_as_password_key_vault_secret_name, reads run_as_password from Key Vault instead)
    - run_as_password_key_vault_secret_name (with run_as_password_key_vault_id, reads run_as_password from Key Vault instead)
    - run_as_user
    - tags
    - error_blob_managed_identity (block):
        - client_id (optional)
        - object_id (optional)
    - output_blob_managed_identity (block):
        - client_id (optional)
        - object_id (optional)
    - parameter (block):
        - name (required)
        - value (required)
    - protected_parameter (block):
        - name (required)
        - value (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                              = string
    name                                  = string
    virtual_machine_id                    = string
    error_blob_uri                        = optional(string)
    output_blob_uri                       = optional(string)
    run_as_password                       = optional(string)
    run_as_password_key_vault_id          = optional(string)
    run_as_password_key_vault_secret_name = optional(string)
    run_as_user                           = optional(string)
    tags                                  = optional(map(string))
    source = object({
      command_id = optional(string)
      script     = optional(string)
      script_uri = optional(string)
      script_uri_managed_identity = optional(object({
        client_id = optional(string)
        object_id = optional(string)
      }))
    })
    error_blob_managed_identity = optional(object({
      client_id = optional(string)
      object_id = optional(string)
    }))
    output_blob_managed_identity = optional(object({
      client_id = optional(string)
      object_id = optional(string)
    }))
    parameter = optional(list(object({
      name  = string
      value = string
    })))
    protected_parameter = optional(list(object({
      name  = string
      value = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        (v.run_as_password_key_vault_id == null) == (v.run_as_password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both run_as_password_key_vault_id and run_as_password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        (length(trimspace(v.name)) > 0) && (length(v.name) >= 1 && length(v.name) <= 80) && (can(regex("^[a-zA-Z0-9._-]+$", v.name))) && (can(regex("^[a-zA-Z0-9]", v.name))) && (can(regex("\\w$", v.name)))
      )
    ])
    error_message = "all of: must not be empty or only whitespace; must be between 1 and 80 characters; may only contain alphanumeric characters, dots, dashes and underscores; must begin with an alphanumeric character; must end with an alphanumeric character or underscore"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.source.command_id == null || (length(v.source.command_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.source.script == null || (length(v.source.script) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.source.script_uri_managed_identity == null || (v.source.script_uri_managed_identity.client_id == null || (length(v.source.script_uri_managed_identity.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.source.script_uri_managed_identity == null || (v.source.script_uri_managed_identity.object_id == null || (length(v.source.script_uri_managed_identity.object_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.error_blob_managed_identity == null || (v.error_blob_managed_identity.client_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.error_blob_managed_identity.client_id))))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.error_blob_managed_identity == null || (v.error_blob_managed_identity.object_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.error_blob_managed_identity.object_id))))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.output_blob_managed_identity == null || (v.output_blob_managed_identity.client_id == null || (length(v.output_blob_managed_identity.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.output_blob_managed_identity == null || (v.output_blob_managed_identity.object_id == null || (length(v.output_blob_managed_identity.object_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.parameter == null || alltrue([for item in v.parameter : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.parameter == null || alltrue([for item in v.parameter : (length(item.value) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.protected_parameter == null || alltrue([for item in v.protected_parameter : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.protected_parameter == null || alltrue([for item in v.protected_parameter : (length(item.value) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.run_as_password == null || (length(v.run_as_password) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.run_as_user == null || (length(v.run_as_user) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_run_commands : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

