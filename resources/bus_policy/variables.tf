variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "policy" {
  type        = string
  description = "(Required) The complete JSON policy for the event bus. Manage each event bus policy through a single resource."
}

variable "event_bus_name" {
  type        = string
  default     = null
  description = "(Optional) The name of the event bus. Defaults to the default event bus."
}
