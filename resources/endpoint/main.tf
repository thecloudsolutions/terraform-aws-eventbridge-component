resource "aws_cloudwatch_event_endpoint" "this" {
  region      = var.region
  description = var.description
  name        = var.name
  role_arn    = var.role_arn

  dynamic "event_bus" {
    for_each = var.event_bus
    content {
      event_bus_arn = event_bus.value.event_bus_arn
    }
  }

  dynamic "replication_config" {
    for_each = var.replication_config != null ? [var.replication_config] : []
    content {
      state = lookup(replication_config.value, "state", null)
    }
  }

  routing_config {
    failover_config {
      primary {
        health_check = var.routing_config.failover_config.primary.health_check
      }

      secondary {
        route = var.routing_config.failover_config.secondary.route
      }
    }
  }
}
