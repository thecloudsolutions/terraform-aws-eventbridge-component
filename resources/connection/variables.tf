variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "name" {
  type        = string
  description = " (Required) The name of the new connection. Maximum of 64 characters consisting of numbers, lower/upper case letters, .,-,_."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) The description of the connection."
}

variable "authorization_type" {
  type        = string
  description = "(Required) Choose the type of authorization to use for the connection. One of API_KEY,BASIC,OAUTH_CLIENT_CREDENTIALS."
}

variable "auth_parameters" {
  type = object({
    api_key = optional(object({
      # (Optional) Parameters used for API_KEY authorization. An API key to include in the header for each authentication request. A maximum of 1 are allowed. Conflicts with basic and oauth
      key = string
      # (Required) Header Name.
      value = string
      # (Required) Header Value. Created and stored in AWS Secrets Manager.
    }))

    basic = optional(object({
      # (Optional) Parameters used for BASIC authorization. A maximum of 1 are allowed. Conflicts with api_key and oauth.
      username = string
      # (Required) A username for the authorization.
      password = string
      # (Required) A password for the authorization. Created and stored in AWS Secrets Manager.
    }))

    connectivity_parameters = optional(object({
      resource_parameters = object({
        resource_configuration_arn = string
      })
    }))

    invocation_http_parameters = optional(object({
      # (Optional) Invocation Http Parameters are additional credentials used to sign each Invocation of the ApiDestination created from this Connection. If the ApiDestination Rule Target has additional HttpParameters, the values will be merged together, with the Connection Invocation Http Parameters taking precedence. Secret values are stored and managed by AWS Secrets Manager. A maximum of 1 are allowed.
      body = optional(list(object({
        # (Optional) Contains additional body string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB.
        key = optional(string)
        # (Optional) The key for the parameter.
        value = optional(string)
        # (Optional) The value of the parameter. Created and stored in AWS Secrets Manager.
        is_value_secret = optional(bool)
        # (Optional) Specified whether the value is secret.
      })), [])

      header = optional(list(object({
        # (Optional) Contains additional header parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
        key = optional(string)
        # (Optional) The key for the parameter.
        value = optional(string)
        # (Optional) The value of the parameter. Created and stored in AWS Secrets Manager.
        is_value_secret = optional(bool)
        # (Optional) Specified whether the value is secret.
      })), [])

      query_string = optional(list(object({
        # (Optional) Contains additional query string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
        key = optional(string)
        # (Optional) The key for the parameter.
        value = optional(string)
        # (Optional) The value of the parameter. Created and stored in AWS Secrets Manager.
        is_value_secret = optional(bool)
        # (Optional) Specified whether the value is secret.
      })), [])
    }))

    oauth = optional(object({
      # (Optional) Parameters used for OAUTH_CLIENT_CREDENTIALS authorization. A maximum of 1 are allowed. Conflicts with basic and api_key.
      authorization_endpoint = string
      # (Required) The URL to the authorization endpoint.
      http_method = string
      # (Required) The HTTP method used to request an access token.

      client_parameters = optional(object({
        # (Optional) Contains the client parameters for OAuth authorization. Contains the following two parameters.
        client_id = string
        # (Required) The client ID for the OAuth credentials.
        client_secret = string
        # (Required) The client secret for the OAuth credentials. Created and stored in AWS Secrets Manager.
      }))

      oauth_http_parameters = object({
        # (Required) OAuth Http Parameters are additional credentials used to sign the request to the authorization endpoint to exchange the OAuth Client information for an access token. Secret values are stored and managed by AWS Secrets Manager. A maximum of 1 are allowed.

        body = optional(list(object({
          # (Optional) Contains additional body string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
          key = optional(string)
          # (Optional) The key for the parameter.
          value = optional(string)
          # (Optional) The value of the parameter. Created and stored in AWS Secrets Manager.
          is_value_secret = optional(bool)
          # (Optional) Specified whether the value is secret.
        })), [])

        header = optional(list(object({
          # (Optional) Contains additional header parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
          key = optional(string)
          # (Optional) The key for the parameter.
          value = optional(string)
          # (Optional) The value of the parameter. Created and stored in AWS Secrets Manager.
          is_value_secret = optional(bool)
          # (Optional) Specified whether the value is secret.
        })), [])

        query_string = optional(list(object({
          # (Optional) Contains additional query string parameters for the connection. You can include up to 100 additional body string parameters per request. Each additional parameter counts towards the event payload size, which cannot exceed 64 KB. Each parameter can contain the following:
          key = optional(string)
          # (Optional) The key for the parameter.
          value = optional(string)
          # (Optional) The value of the parameter. Created and stored in AWS Secrets Manager.
          is_value_secret = optional(bool)
          # (Optional) Specified whether the value is secret.
        })), [])
      })
    }))
  })
  sensitive   = true
  description = "(Required) Parameters used for authorization. A maximum of 1 are allowed."
}

variable "invocation_connectivity_parameters" {
  type = object({
    resource_parameters = object({
      resource_configuration_arn = string
    })
  })
  default     = null
  description = "(Optional) Parameters used to invoke a private API."
}

variable "kms_key_identifier" {
  type        = string
  default     = null
  description = "(Optional) Identifier of the AWS KMS customer managed key used to encrypt the connection."
}
