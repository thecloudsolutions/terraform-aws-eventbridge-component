module "bus" {
  source = "../resources/bus"

  count = var.bus != null ? 1 : 0

  region             = lookup(var.bus, "region", null)
  name               = var.bus.name
  dead_letter_config = lookup(var.bus, "dead_letter_config", null)
  description        = lookup(var.bus, "description", null)
  event_source_name  = lookup(var.bus, "event_source_name", null)
  kms_key_identifier = lookup(var.bus, "kms_key_identifier", null)
  log_config         = lookup(var.bus, "log_config", null)

  tags = lookup(var.bus, "tags", null)
}

module "bus_policy" {
  source = "../resources/bus_policy"

  for_each = var.bus_policies

  region         = try(each.value.region, null) != null ? each.value.region : each.value.event_bus_name == null ? try(module.bus[0].region, null) : null
  policy         = each.value.policy
  event_bus_name = try(each.value.event_bus_name, null) != null ? each.value.event_bus_name : try(module.bus[0].name, null)
}

module "rule" {
  source = "../resources/rule"

  for_each = var.rules

  region              = try(each.value.region, null) != null ? each.value.region : each.value.event_bus_name == null ? try(module.bus[0].region, null) : null
  event_bus_name      = try(each.value.event_bus_name, null) != null ? each.value.event_bus_name : try(module.bus[0].name, null)
  name                = lookup(each.value, "name", null)
  name_prefix         = lookup(each.value, "name_prefix", null)
  schedule_expression = lookup(each.value, "schedule_expression", null)
  event_pattern       = lookup(each.value, "event_pattern", null)
  force_destroy       = lookup(each.value, "force_destroy", null)
  description         = lookup(each.value, "description", null)
  role_arn            = lookup(each.value, "role_arn", null)
  is_enabled          = lookup(each.value, "is_enabled", null)
  state               = lookup(each.value, "state", null)

  tags = lookup(each.value, "tags", null)
}

module "target" {
  source = "../resources/target"

  for_each = var.targets

  region                    = try(each.value.region, null) != null ? each.value.region : each.value.rule == null ? module.rule[each.value.rule_custom_name].region : each.value.event_bus_name == null ? try(module.bus[0].region, null) : null
  arn                       = try(each.value.arn, null) != null ? each.value.arn : module.api_destination[each.value.api_destination_custom_name].arn
  rule                      = try(each.value.rule, null) != null ? each.value.rule : module.rule[each.value.rule_custom_name].name
  event_bus_name            = try(each.value.event_bus_name, null) != null ? each.value.event_bus_name : each.value.rule == null ? module.rule[each.value.rule_custom_name].event_bus_name : try(module.bus[0].name, null)
  force_destroy             = lookup(each.value, "force_destroy", null)
  input                     = lookup(each.value, "input", null)
  input_path                = lookup(each.value, "input_path", null)
  role_arn                  = lookup(each.value, "role_arn", null)
  target_id                 = lookup(each.value, "target_id", null)
  appsync_target            = lookup(each.value, "appsync_target", null)
  batch_target              = lookup(each.value, "batch_target", null)
  dead_letter_config        = lookup(each.value, "dead_letter_config", null)
  ecs_target                = lookup(each.value, "ecs_target", null)
  http_target               = lookup(each.value, "http_target", null)
  input_transformer         = lookup(each.value, "input_transformer", null)
  kinesis_target            = lookup(each.value, "kinesis_target", null)
  run_command_targets       = lookup(each.value, "run_command_targets", null)
  redshift_target           = lookup(each.value, "redshift_target", null)
  retry_policy              = lookup(each.value, "retry_policy", null)
  sqs_target                = lookup(each.value, "sqs_target", null)
  sagemaker_pipeline_target = lookup(each.value, "sagemaker_pipeline_target", null)
}

module "archive" {
  source = "../resources/archive"

  for_each = var.archives

  region             = try(each.value.region, null) != null ? each.value.region : each.value.event_source_arn == null ? module.bus[0].region : null
  name               = each.value.name
  event_source_arn   = try(each.value.event_source_arn, null) != null ? each.value.event_source_arn : module.bus[0].arn
  description        = lookup(each.value, "description", null)
  event_pattern      = lookup(each.value, "event_pattern", null)
  retention_days     = lookup(each.value, "retention_days", null)
  kms_key_identifier = lookup(each.value, "kms_key_identifier", null)
}

module "connection" {
  source = "../resources/connection"

  for_each = var.connections

  region                             = lookup(each.value, "region", null)
  name                               = each.value.name
  authorization_type                 = each.value.authorization_type
  auth_parameters                    = each.value.auth_parameters
  description                        = lookup(each.value, "description", null)
  kms_key_identifier                 = lookup(each.value, "kms_key_identifier", null)
  invocation_connectivity_parameters = lookup(each.value, "invocation_connectivity_parameters", null)
}

module "api_destination" {
  source = "../resources/api_destination"

  for_each = var.api_destinations

  region                           = try(each.value.region, null) != null ? each.value.region : each.value.connection_arn == null ? module.connection[each.value.connection_custom_name].region : null
  name                             = each.value.name
  invocation_endpoint              = each.value.invocation_endpoint
  http_method                      = each.value.http_method
  connection_arn                   = try(each.value.connection_arn, null) != null ? each.value.connection_arn : module.connection[each.value.connection_custom_name].arn
  description                      = lookup(each.value, "description", null)
  invocation_rate_limit_per_second = lookup(each.value, "invocation_rate_limit_per_second", null)
}

module "endpoint" {
  source = "../resources/endpoint"

  for_each = var.endpoints

  region             = lookup(each.value, "region", null)
  name               = each.value.name
  event_bus          = each.value.event_bus
  routing_config     = each.value.routing_config
  description        = lookup(each.value, "description", null)
  role_arn           = lookup(each.value, "role_arn", null)
  replication_config = lookup(each.value, "replication_config", null)
}
