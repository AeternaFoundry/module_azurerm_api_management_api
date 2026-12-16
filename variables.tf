variable "api_management_apis" {
  description = <<EOT
Map of api_management_apis, attributes below
Required:
    - api_management_name
    - name
    - resource_group_name
    - revision
Optional:
    - api_type
    - description
    - display_name
    - path
    - protocols
    - revision_description
    - service_url
    - source_api_id
    - subscription_required
    - terms_of_service_url
    - version
    - version_description
    - version_set_id
    - contact (block):
        - email (optional)
        - name (optional)
        - url (optional)
    - import (block):
        - content_format (required)
        - content_value (required)
        - wsdl_selector (optional, block):
            - endpoint_name (required)
            - service_name (required)
    - license (block):
        - name (optional)
        - url (optional)
    - oauth2_authorization (block):
        - authorization_server_name (required)
        - scope (optional)
    - openid_authentication (block):
        - bearer_token_sending_methods (optional)
        - openid_provider_name (required)
    - subscription_key_parameter_names (block):
        - header (required)
        - query (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_name   = string
    name                  = string
    resource_group_name   = string
    revision              = string
    api_type              = optional(string)
    description           = optional(string)
    display_name          = optional(string)
    path                  = optional(string)
    protocols             = optional(set(string))
    revision_description  = optional(string)
    service_url           = optional(string)
    source_api_id         = optional(string)
    subscription_required = optional(bool)
    terms_of_service_url  = optional(string)
    version               = optional(string)
    version_description   = optional(string)
    version_set_id        = optional(string)
    contact = optional(object({
      email = optional(string)
      name  = optional(string)
      url   = optional(string)
    }))
    import = optional(object({
      content_format = string
      content_value  = string
      wsdl_selector = optional(object({
        endpoint_name = string
        service_name  = string
      }))
    }))
    license = optional(object({
      name = optional(string)
      url  = optional(string)
    }))
    oauth2_authorization = optional(object({
      authorization_server_name = string
      scope                     = optional(string)
    }))
    openid_authentication = optional(object({
      bearer_token_sending_methods = optional(set(string))
      openid_provider_name         = string
    }))
    subscription_key_parameter_names = optional(object({
      header = string
      query  = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.protocols == null || (alltrue([for x in v.protocols : contains(["http", "https", "ws", "wss"], x)]))
      )
    ])
    error_message = "must be one of: \"http\", \"https\", \"ws\", \"wss\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        length(v.revision) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.revision_description == null || (length(v.revision_description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.api_type == null || (contains(["graphql", "http", "soap", "websocket"], v.api_type))
      )
    ])
    error_message = "must be one of: \"graphql\", \"http\", \"soap\", \"websocket\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.contact == null || (v.contact.name == null || (length(v.contact.name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.import == null || (length(v.import.content_value) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.import == null || (contains(["openapi", "openapi+json", "openapi+json-link", "openapi-link", "swagger-json", "swagger-link-json", "wadl-link-json", "wadl-xml", "wsdl", "wsdl-link"], v.import.content_format))
      )
    ])
    error_message = "must be one of: \"openapi\", \"openapi+json\", \"openapi+json-link\", \"openapi-link\", \"swagger-json\", \"swagger-link-json\", \"wadl-link-json\", \"wadl-xml\", \"wsdl\", \"wsdl-link\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.import == null || (v.import.wsdl_selector == null || (length(v.import.wsdl_selector.service_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.import == null || (v.import.wsdl_selector == null || (length(v.import.wsdl_selector.endpoint_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.license == null || (v.license.name == null || (length(v.license.name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.subscription_key_parameter_names == null || (length(v.subscription_key_parameter_names.header) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.subscription_key_parameter_names == null || (length(v.subscription_key_parameter_names.query) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.oauth2_authorization == null || (can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.oauth2_authorization.authorization_server_name)))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.openid_authentication == null || (can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.openid_authentication.openid_provider_name)))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.openid_authentication == null || (v.openid_authentication.bearer_token_sending_methods == null || (alltrue([for x in v.openid_authentication.bearer_token_sending_methods : contains(["authorizationHeader", "query"], x)])))
      )
    ])
    error_message = "must be one of: \"authorizationHeader\", \"query\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_apis : (
        v.version_description == null || (length(v.version_description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

