variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) A description of the global endpoint."
}

variable "event_bus" {
  type = list(object({
    event_bus_arn = string
    # (Required) The ARN of the event bus the endpoint is associated with.
  }))
  description = "(Required) The event buses to use. The names of the event buses must be identical in each Region. Exactly two event buses are required."
}

variable "name" {
  type        = string
  description = "(Required) The name of the global endpoint."
}

variable "replication_config" {
  type = object({
    state = optional(string)
    # (Optional) The state of event replication. Valid values: ENABLED, DISABLED. The default state is ENABLED, which means you must supply a role_arn. If you don't have a role_arn or you don't want event replication enabled, set state to DISABLED.
  })
  default     = null
  description = "(Optional) Parameters used for replication. "
}

variable "role_arn" {
  type        = string
  default     = null
  description = "(Optional) The ARN of the IAM role used for replication between event buses."
}

variable "routing_config" {
  type = object({
    failover_config = object({
      # (Required) Parameters used for failover. This includes what triggers failover and what happens when it's triggered.

      primary = object({
        # (Required) Parameters used for the primary Region.
        health_check = optional(string)
        # (Optional) The ARN of the health check used by the endpoint to determine whether failover is triggered.
      })

      secondary = object({
        # (Required) Parameters used for the secondary Region, the Region that events are routed to when failover is triggered or event replication is enabled.
        route = optional(string)
        # (Optional) The name of the secondary Region.
      })
    })
  })
  description = "(Required) Parameters used for routing, including the health check and secondary Region."
}
