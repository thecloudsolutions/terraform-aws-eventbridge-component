variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "name" {
  type        = string
  description = "(Required) The name of the new event archive. The archive name cannot exceed 48 characters."
}

variable "event_source_arn" {
  type        = string
  description = "(Required) Event bus source ARN from where these events should be archived."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) The description of the new event archive."
}

variable "event_pattern" {
  type        = string
  default     = null
  description = "(Optional) Instructs the new event archive to only capture events matched by this pattern. By default, it attempts to archive every event received in the event_source_arn."
}

variable "kms_key_identifier" {
  type        = string
  default     = null
  description = "(Optional) Identifier of the AWS KMS customer managed key used to encrypt the archive."
}

variable "retention_days" {
  type        = number
  default     = null
  description = "(Optional) The maximum number of days to retain events in the new event archive. By default, it archives indefinitely."
}
