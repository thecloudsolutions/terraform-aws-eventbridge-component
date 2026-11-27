resource "aws_cloudwatch_event_target" "this" {
  region         = var.region
  arn            = var.arn
  rule           = var.rule
  input          = var.input
  input_path     = var.input_path
  event_bus_name = var.event_bus_name
  force_destroy  = var.force_destroy
  role_arn       = var.role_arn
  target_id      = var.target_id

  dynamic "appsync_target" {
    for_each = var.appsync_target != null ? [var.appsync_target] : []
    content {
      graphql_operation = lookup(appsync_target.value, "graphql_operation", null)
    }
  }

  dynamic "batch_target" {
    for_each = var.batch_target != null ? [var.batch_target] : []
    content {
      job_definition = batch_target.value.job_definition
      job_name       = batch_target.value.job_name
      array_size     = lookup(batch_target.value, "array_size", null)
      job_attempts   = lookup(batch_target.value, "job_attempts", null)
    }
  }

  dynamic "dead_letter_config" {
    for_each = var.dead_letter_config != null ? [var.dead_letter_config] : []
    content {
      arn = lookup(dead_letter_config.value, "arn", null)
    }
  }

  dynamic "ecs_target" {
    for_each = var.ecs_target != null ? [var.ecs_target] : []
    content {
      task_definition_arn = ecs_target.value.task_definition_arn

      dynamic "capacity_provider_strategy" {
        for_each = ecs_target.value.capacity_provider_strategy
        content {
          capacity_provider = capacity_provider_strategy.value.capacity_provider
          weight            = lookup(capacity_provider_strategy.value, "weight", null)
          base              = lookup(capacity_provider_strategy.value, "base", null)
        }
      }

      enable_ecs_managed_tags = lookup(ecs_target.value, "enable_ecs_managed_tags", null)
      enable_execute_command  = lookup(ecs_target.value, "enable_execute_command", null)
      group                   = lookup(ecs_target.value, "group", null)
      launch_type             = lookup(ecs_target.value, "launch_type", null)

      dynamic "network_configuration" {
        for_each = ecs_target.value.network_configuration != null ? [ecs_target.value.network_configuration] : []
        content {
          subnets          = network_configuration.value.subnets
          security_groups  = lookup(network_configuration.value, "security_groups", null)
          assign_public_ip = lookup(network_configuration.value, "assign_public_ip", null)
        }
      }

      dynamic "ordered_placement_strategy" {
        for_each = ecs_target.value.ordered_placement_strategy
        content {
          type  = ordered_placement_strategy.value.type
          field = lookup(ordered_placement_strategy.value, "field", null)
        }
      }

      dynamic "placement_constraint" {
        for_each = ecs_target.value.placement_constraint
        content {
          type       = placement_constraint.value.type
          expression = lookup(placement_constraint.value, "expression", null)
        }
      }

      platform_version = lookup(ecs_target.value, "platform_version", null)
      propagate_tags   = lookup(ecs_target.value, "propagate_tags", null)
      task_count       = lookup(ecs_target.value, "task_count", null)
      tags             = lookup(ecs_target.value, "tags", null)
    }
  }

  dynamic "http_target" {
    for_each = var.http_target != null ? [var.http_target] : []
    content {
      header_parameters       = lookup(http_target.value, "header_parameters", null)
      path_parameter_values   = lookup(http_target.value, "path_parameter_values", null)
      query_string_parameters = lookup(http_target.value, "query_string_parameters", null)
    }
  }

  dynamic "input_transformer" {
    for_each = var.input_transformer != null ? [var.input_transformer] : []
    content {
      input_template = input_transformer.value.input_template
      input_paths    = lookup(input_transformer.value, "input_paths", null)
    }
  }

  dynamic "kinesis_target" {
    for_each = var.kinesis_target != null ? [var.kinesis_target] : []
    content {
      partition_key_path = lookup(kinesis_target.value, "partition_key_path", null)
    }
  }

  dynamic "run_command_targets" {
    for_each = var.run_command_targets
    content {
      key    = run_command_targets.value.key
      values = run_command_targets.value.values
    }
  }

  dynamic "redshift_target" {
    for_each = var.redshift_target != null ? [var.redshift_target] : []
    content {
      database            = redshift_target.value.database
      db_user             = lookup(redshift_target.value, "db_user", null)
      secrets_manager_arn = lookup(redshift_target.value, "secrets_manager_arn", null)
      sql                 = lookup(redshift_target.value, "sql", null)
      statement_name      = lookup(redshift_target.value, "statement_name", null)
      with_event          = lookup(redshift_target.value, "with_event", null)
    }
  }

  dynamic "retry_policy" {
    for_each = var.retry_policy != null ? [var.retry_policy] : []
    content {
      maximum_event_age_in_seconds = lookup(retry_policy.value, "maximum_event_age_in_seconds", null)
      maximum_retry_attempts       = lookup(retry_policy.value, "maximum_retry_attempts", null)
    }
  }

  dynamic "sagemaker_pipeline_target" {
    for_each = var.sagemaker_pipeline_target != null ? [var.sagemaker_pipeline_target] : []
    content {

      dynamic "pipeline_parameter_list" {
        for_each = sagemaker_pipeline_target.value.pipeline_parameter_list
        content {
          name  = pipeline_parameter_list.value.name
          value = pipeline_parameter_list.value.value
        }
      }
    }
  }

  dynamic "sqs_target" {
    for_each = var.sqs_target != null ? [var.sqs_target] : []
    content {
      message_group_id = lookup(sqs_target.value, "message_group_id", null)
    }
  }
}
