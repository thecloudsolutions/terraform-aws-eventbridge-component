resource "aws_cloudwatch_event_bus" "this" {
  region             = var.region
  name               = var.name
  description        = var.description
  event_source_name  = var.event_source_name
  kms_key_identifier = var.kms_key_identifier

  dynamic "dead_letter_config" {
    for_each = var.dead_letter_config != null ? [var.dead_letter_config] : []
    content {
      arn = lookup(dead_letter_config.value, "arn", null)
    }
  }

  dynamic "log_config" {
    for_each = var.log_config != null ? [var.log_config] : []
    content {
      include_detail = lookup(log_config.value, "include_detail", null)
      level          = lookup(log_config.value, "level", null)
    }
  }

  tags = var.tags
}
