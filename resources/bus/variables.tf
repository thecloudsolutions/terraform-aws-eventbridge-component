variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "name" {
  type        = string
  description = "(Required) The name of the new event bus. The names of custom event buses can't contain the / character. To create a partner event bus, ensure the name matches the event_source_name."
}

variable "dead_letter_config" {
  type = object({
    arn = optional(string)
  })
  default     = null
  description = "(Optional) Configuration details of the Amazon SQS queue used as a dead-letter queue."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Event bus description."
}

variable "event_source_name" {
  type        = string
  default     = null
  description = "(Optional) The partner event source that the new event bus will be matched with. Must match name."
}

variable "kms_key_identifier" {
  type        = string
  default     = null
  description = "(Optional) Identifier of the AWS KMS customer managed key used to encrypt events on the event bus."
}

variable "log_config" {
  type = object({
    include_detail = optional(string)
    level          = optional(string)
  })
  default     = null
  description = "(Optional) Logging configuration settings for the event bus."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags to assign to the resource. If configured with a provider default_tags configuration block present, tags with matching keys will overwrite those defined at the provider-level."
}
