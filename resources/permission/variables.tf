variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "principal" {
  type        = string
  description = "(Required) The 12-digit AWS account ID that you are permitting to put events to your default event bus. Specify * to permit any account to put events to your default event bus, optionally limited by condition."
}

variable "statement_id" {
  type        = string
  description = "(Required) An identifier string for the external account that you are granting permissions to."
}

variable "action" {
  type        = string
  default     = null
  description = "(Optional) The action that you are enabling the other account to perform. Defaults to events:PutEvents."

}

variable "condition" {
  type = object({
    key = string
    # (Required) Key for the condition. Valid values: aws:PrincipalOrgID.
    type = string
    # (Required) Type of condition. Value values: StringEquals.
    value = string
    # (Required) Value for the key.
  })
  default     = null
  description = "(Optional) Configuration block to limit the event bus permissions you are granting to only accounts that fulfill the condition."
}

variable "event_bus_name" {
  type        = string
  default     = null
  description = "(Optional) The name of the event bus to set the permissions on. If you omit this, the permissions are set on the default event bus."
}
