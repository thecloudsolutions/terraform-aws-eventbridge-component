variable "eventbridge_map" {
  type = map(object({
    bus = optional(object({
      region = optional(string)
      name   = string
      dead_letter_config = optional(object({
        arn = optional(string)
      }))
      description        = optional(string)
      event_source_name  = optional(string)
      kms_key_identifier = optional(string)
      log_config = optional(object({
        include_detail = optional(string)
        level          = optional(string)
      }))
      tags = optional(map(string))
    }))

    # Each event bus must have only one complete policy owner.
    bus_policies = optional(map(object({
      region         = optional(string)
      policy         = string
      event_bus_name = optional(string)
    })), {})

    rules = optional(map(object({
      region              = optional(string)
      name                = optional(string)
      name_prefix         = optional(string)
      schedule_expression = optional(string)
      event_bus_name      = optional(string)
      event_pattern       = optional(string)
      force_destroy       = optional(bool)
      description         = optional(string)
      role_arn            = optional(string)
      is_enabled          = optional(bool)
      state               = optional(string)
      tags                = optional(map(string))
    })), {})

    targets = optional(map(object({
      region                      = optional(string)
      arn                         = optional(string)
      api_destination_custom_name = optional(string)
      # (Optional) Key in api_destinations. Used when arn is omitted.
      rule             = optional(string)
      rule_custom_name = optional(string)
      event_bus_name   = optional(string)
      force_destroy    = optional(bool)
      input            = optional(string)
      input_path       = optional(string)
      role_arn         = optional(string)
      target_id        = optional(string)

      appsync_target = optional(object({
        graphql_operation = optional(string)
      }))

      batch_target = optional(object({
        job_definition = string
        job_name       = string
        array_size     = optional(number)
        job_attempts   = optional(number)
      }))

      dead_letter_config = optional(object({
        arn = optional(string)
      }))

      ecs_target = optional(object({
        task_definition_arn     = string
        enable_ecs_managed_tags = optional(bool)
        enable_execute_command  = optional(bool)
        group                   = optional(string)
        launch_type             = optional(string)
        platform_version        = optional(string)
        propagate_tags          = optional(string)
        task_count              = optional(number)
        tags                    = optional(map(string))

        capacity_provider_strategy = optional(set(object({
          capacity_provider = string
          weight            = optional(number)
          base              = optional(number)
        })), [])

        network_configuration = optional(object({
          subnets          = set(string)
          security_groups  = optional(set(string))
          assign_public_ip = optional(bool)
        }))

        ordered_placement_strategy = optional(list(object({
          type  = string
          field = optional(string)
        })), [])

        placement_constraint = optional(set(object({
          type       = string
          expression = optional(string)
        })), [])
      }))

      http_target = optional(object({
        header_parameters       = optional(map(string))
        path_parameter_values   = optional(list(string))
        query_string_parameters = optional(map(string))
      }))

      input_transformer = optional(object({
        input_template = string
        input_paths    = optional(map(string))
      }))

      kinesis_target = optional(object({
        partition_key_path = optional(string)
      }))

      run_command_targets = optional(list(object({
        key    = string
        values = list(string)
      })), [])

      redshift_target = optional(object({
        database            = string
        db_user             = optional(string)
        secrets_manager_arn = optional(string)
        sql                 = optional(string)
        statement_name      = optional(string)
        with_event          = optional(bool)
      }))

      retry_policy = optional(object({
        maximum_event_age_in_seconds = optional(number)
        maximum_retry_attempts       = optional(number)
      }))

      sqs_target = optional(object({
        message_group_id = optional(string)
      }))

      sagemaker_pipeline_target = optional(object({
        pipeline_parameter_list = optional(set(object({
          name  = string
          value = string
        })), [])
      }))
    })), {})

    archives = optional(map(object({
      region           = optional(string)
      name             = string
      event_source_arn = optional(string)
      # (Optional) Source event bus ARN. Defaults to the event bus created by this unit.
      description        = optional(string)
      event_pattern      = optional(string)
      retention_days     = optional(number)
      kms_key_identifier = optional(string)
    })), {})

    connections = optional(map(object({
      region             = optional(string)
      name               = string
      authorization_type = string
      description        = optional(string)
      kms_key_identifier = optional(string)

      auth_parameters = object({
        api_key = optional(object({
          key   = string
          value = string
        }))
        basic = optional(object({
          username = string
          password = string
        }))
        connectivity_parameters = optional(object({
          resource_parameters = object({
            resource_configuration_arn = string
          })
        }))
        invocation_http_parameters = optional(object({
          body = optional(list(object({
            key             = optional(string)
            value           = optional(string)
            is_value_secret = optional(bool)
          })), [])
          header = optional(list(object({
            key             = optional(string)
            value           = optional(string)
            is_value_secret = optional(bool)
          })), [])
          query_string = optional(list(object({
            key             = optional(string)
            value           = optional(string)
            is_value_secret = optional(bool)
          })), [])
        }))
        oauth = optional(object({
          authorization_endpoint = string
          http_method            = string
          client_parameters = optional(object({
            client_id     = string
            client_secret = string
          }))
          oauth_http_parameters = object({
            body = optional(list(object({
              key             = optional(string)
              value           = optional(string)
              is_value_secret = optional(bool)
            })), [])
            header = optional(list(object({
              key             = optional(string)
              value           = optional(string)
              is_value_secret = optional(bool)
            })), [])
            query_string = optional(list(object({
              key             = optional(string)
              value           = optional(string)
              is_value_secret = optional(bool)
            })), [])
          })
        }))
      })

      invocation_connectivity_parameters = optional(object({
        resource_parameters = object({
          resource_configuration_arn = string
        })
      }))
    })), {})

    api_destinations = optional(map(object({
      region                 = optional(string)
      name                   = string
      invocation_endpoint    = string
      http_method            = string
      connection_arn         = optional(string)
      connection_custom_name = optional(string)
      # (Optional) Key in connections. Used when connection_arn is omitted.
      description                      = optional(string)
      invocation_rate_limit_per_second = optional(number)
    })), {})

    endpoints = optional(map(object({
      region      = optional(string)
      name        = string
      description = optional(string)
      role_arn    = optional(string)
      event_bus = list(object({
        event_bus_arn = string
      }))
      replication_config = optional(object({
        state = optional(string)
      }))
      routing_config = object({
        failover_config = object({
          primary = object({
            health_check = optional(string)
          })
          secondary = object({
            route = optional(string)
          })
        })
      })
    })), {})
  }))

  description = "Keyed collection of eventbridge definitions"
}
