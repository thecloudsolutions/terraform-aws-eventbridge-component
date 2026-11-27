variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional) The name of the rule. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional) Creates a unique name beginning with the specified prefix. Conflicts with name."
}

variable "schedule_expression" {
  type        = string
  default     = null
  description = "(Optional) The scheduling expression. For example, cron(0 20 * * ? *) or rate(5 minutes). At least one of schedule_expression or event_pattern is required. Can only be used on the default event bus."
}

variable "event_bus_name" {
  type        = string
  default     = null
  description = "(Optional) The event bus to associate with this rule. If you omit this, the default event bus is used."
}

variable "event_pattern" {
  type        = string
  default     = null
  description = "(Optional) The event pattern described a JSON object. At least one of schedule_expression or event_pattern is required."
}

variable "force_destroy" {
  type        = bool
  default     = null
  description = "(Optional) Used to delete managed rules created by AWS. Defaults to false."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) The description of the rule."
}

variable "role_arn" {
  type        = string
  default     = null
  description = "(Optional) The Amazon Resource Name (ARN) associated with the role that is used for target invocation."
}

variable "is_enabled" {
  type        = bool
  default     = null
  description = "(Optional, Deprecated) Whether the rule is enabled. Use state instead. Conflicts with state."
}

variable "state" {
  type        = string
  default     = null
  description = "(Optional) State of the rule. Valid values are DISABLED, ENABLED, and ENABLED_WITH_ALL_CLOUDTRAIL_MANAGEMENT_EVENTS. When state is ENABLED, the rule is enabled for all events except those delivered by CloudTrail. To also enable the rule for events delivered by CloudTrail, set state to ENABLED_WITH_ALL_CLOUDTRAIL_MANAGEMENT_EVENTS. Defaults to ENABLED. Conflicts with is_enabled."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to all modules."
}
