<!-- markdownlint-disable -->
[![Release](https://img.shields.io/github/v/release/thecloudsolutions/terraform-aws-eventbridge-component?style=for-the-badge&color=6150E8)](https://github.com/thecloudsolutions/terraform-aws-eventbridge-component/releases)
[![Commit](https://img.shields.io/github/last-commit/thecloudsolutions/terraform-aws-eventbridge-component?style=for-the-badge&color=FF9800)](https://github.com/thecloudsolutions/terraform-aws-eventbridge-component/commits)
[![Issues](https://img.shields.io/github/issues/thecloudsolutions/terraform-aws-eventbridge-component?style=for-the-badge&color=BB019E)](https://github.com/thecloudsolutions/terraform-aws-eventbridge-component/issues)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-009FD2?style=for-the-badge)](#requirements)
[![License](https://img.shields.io/github/license/thecloudsolutions/terraform-aws-eventbridge-component?style=for-the-badge&color=3FB950)](https://github.com/thecloudsolutions/terraform-aws-eventbridge-component/blob/main/LICENSE)

# terraform-aws-eventbridge-component

[![Cloud Solutions Banner][banner]](https://thecloudsolutions.com/)

[![Sponsor Us](https://img.shields.io/badge/sponsor_us-FF9800?style=for-the-badge)](https://github.com/sponsors/thecloudsolutions)
[![Hire Us](https://img.shields.io/badge/hire_us-009FD2?style=for-the-badge)](https://thecloudsolutions.com/contact-us)
[![Maintained By](https://img.shields.io/badge/maintained_by-Cloud_Solutions-6150E8?style=for-the-badge)](https://thecloudsolutions.com/)

## Description

Terraform component that creates and manages Amazon EventBridge event buses, bus policies, rules, targets, archives, connections, API destinations, and global endpoints. Supports event patterns, schedules, input transformation, retry policies, dead-letter configuration, and failover routing.

## Variable Naming

In all Cloud Solutions **components** and **modules**, we intentionally use the _map suffix for input variables that accept map(object(...)).

For example:
```hcl
variable "eventbridge_map" {
  type        = map(object({ ... }))
  description = "Keyed collection of eventbridge definitions"
}
```
⚠️ This is a deliberate deviation from [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style).

We fully acknowledge that this naming convention does not follow the Terraform style guide, which recommends naming variables based on what they represent, not how they're implemented. We understand this, and want to emphasize:

1. This is a deliberate, informed decision, not an oversight.
2. Our primary goal is clarity and consistency for developers using our modules.
3. The intent is to give users immediate understanding of what kind of structure they're supplying.

### ✅ Why we made this decision (for our components and modules only)

This convention exists only within our components and modules structure. Here's why it works well for us:

1. Instant clarity for users - The _map suffix immediately signals that the variable supports multiple instances, each keyed by name. This avoids confusion around whether a variable is singular or plural.
2. Uniformity across all resources - Instead of struggling with awkward plurals (like kmses, rdses, vpcs, cloudfronts, account_managements) or inconsistent suffixes (_configs, _definitions, etc.), we use one simple, predictable pattern.
3. Avoids naming collisions - The _map suffix never conflicts with native Terraform or AWS resource types.
4. Future-proof for contributors - When contributors see _map, they can safely assume the structure is a map(object(...)) without checking variables.tf.

### 🙌 What this means for contributors

If you're contributing to Cloud Solutions components or modules, please:

1. Use the _map suffix when introducing a new map(object(...)) variable.
2. Follow the naming pattern consistently: rds_map, vpc_map, cloudfront_map, etc.
3. Don't apply this convention to Terraform projects outside components or modules - it's a local convention, not a global best practice.

If you have strong opinions or ideas for evolving this standard, you're welcome to open a discussion.

## Usage

```hcl
module "terraform-aws-eventbridge-component" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-eventbridge-component.git"
  # Cloud Solutions recommends to pin every module to a specific version
  # ?ref=x.x.x

  # Required variables
  eventbridge_map = {
    key = <value>
  }
}
```

> [!IMPORTANT]
> In our examples we don't pin modules to specific versions to keep the documentation aligned with the latest releases.
> However, for your own projects, we recommend to pin each module to the exact version you're using. This approach helps maintain the stability of your infrastructure.
> Additionally, adopting a structured process for version updates will help prevent unexpected changes.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_eventbridge"></a> [eventbridge](#module\_eventbridge) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_eventbridge_map"></a> [eventbridge\_map](#input\_eventbridge\_map) | Keyed collection of eventbridge definitions | <pre>map(object({<br/>    bus = optional(object({<br/>      region = optional(string)<br/>      name   = string<br/>      dead_letter_config = optional(object({<br/>        arn = optional(string)<br/>      }))<br/>      description        = optional(string)<br/>      event_source_name  = optional(string)<br/>      kms_key_identifier = optional(string)<br/>      log_config = optional(object({<br/>        include_detail = optional(string)<br/>        level          = optional(string)<br/>      }))<br/>      tags = optional(map(string))<br/>    }))<br/><br/>    # Each event bus must have only one complete policy owner.<br/>    bus_policies = optional(map(object({<br/>      region         = optional(string)<br/>      policy         = string<br/>      event_bus_name = optional(string)<br/>    })), {})<br/><br/>    rules = optional(map(object({<br/>      region              = optional(string)<br/>      name                = optional(string)<br/>      name_prefix         = optional(string)<br/>      schedule_expression = optional(string)<br/>      event_bus_name      = optional(string)<br/>      event_pattern       = optional(string)<br/>      force_destroy       = optional(bool)<br/>      description         = optional(string)<br/>      role_arn            = optional(string)<br/>      is_enabled          = optional(bool)<br/>      state               = optional(string)<br/>      tags                = optional(map(string))<br/>    })), {})<br/><br/>    targets = optional(map(object({<br/>      region                      = optional(string)<br/>      arn                         = optional(string)<br/>      api_destination_custom_name = optional(string)<br/>      # (Optional) Key in api_destinations. Used when arn is omitted.<br/>      rule             = optional(string)<br/>      rule_custom_name = optional(string)<br/>      event_bus_name   = optional(string)<br/>      force_destroy    = optional(bool)<br/>      input            = optional(string)<br/>      input_path       = optional(string)<br/>      role_arn         = optional(string)<br/>      target_id        = optional(string)<br/><br/>      appsync_target = optional(object({<br/>        graphql_operation = optional(string)<br/>      }))<br/><br/>      batch_target = optional(object({<br/>        job_definition = string<br/>        job_name       = string<br/>        array_size     = optional(number)<br/>        job_attempts   = optional(number)<br/>      }))<br/><br/>      dead_letter_config = optional(object({<br/>        arn = optional(string)<br/>      }))<br/><br/>      ecs_target = optional(object({<br/>        task_definition_arn     = string<br/>        enable_ecs_managed_tags = optional(bool)<br/>        enable_execute_command  = optional(bool)<br/>        group                   = optional(string)<br/>        launch_type             = optional(string)<br/>        platform_version        = optional(string)<br/>        propagate_tags          = optional(string)<br/>        task_count              = optional(number)<br/>        tags                    = optional(map(string))<br/><br/>        capacity_provider_strategy = optional(set(object({<br/>          capacity_provider = string<br/>          weight            = optional(number)<br/>          base              = optional(number)<br/>        })), [])<br/><br/>        network_configuration = optional(object({<br/>          subnets          = set(string)<br/>          security_groups  = optional(set(string))<br/>          assign_public_ip = optional(bool)<br/>        }))<br/><br/>        ordered_placement_strategy = optional(list(object({<br/>          type  = string<br/>          field = optional(string)<br/>        })), [])<br/><br/>        placement_constraint = optional(set(object({<br/>          type       = string<br/>          expression = optional(string)<br/>        })), [])<br/>      }))<br/><br/>      http_target = optional(object({<br/>        header_parameters       = optional(map(string))<br/>        path_parameter_values   = optional(list(string))<br/>        query_string_parameters = optional(map(string))<br/>      }))<br/><br/>      input_transformer = optional(object({<br/>        input_template = string<br/>        input_paths    = optional(map(string))<br/>      }))<br/><br/>      kinesis_target = optional(object({<br/>        partition_key_path = optional(string)<br/>      }))<br/><br/>      run_command_targets = optional(list(object({<br/>        key    = string<br/>        values = list(string)<br/>      })), [])<br/><br/>      redshift_target = optional(object({<br/>        database            = string<br/>        db_user             = optional(string)<br/>        secrets_manager_arn = optional(string)<br/>        sql                 = optional(string)<br/>        statement_name      = optional(string)<br/>        with_event          = optional(bool)<br/>      }))<br/><br/>      retry_policy = optional(object({<br/>        maximum_event_age_in_seconds = optional(number)<br/>        maximum_retry_attempts       = optional(number)<br/>      }))<br/><br/>      sqs_target = optional(object({<br/>        message_group_id = optional(string)<br/>      }))<br/><br/>      sagemaker_pipeline_target = optional(object({<br/>        pipeline_parameter_list = optional(set(object({<br/>          name  = string<br/>          value = string<br/>        })), [])<br/>      }))<br/>    })), {})<br/><br/>    archives = optional(map(object({<br/>      region           = optional(string)<br/>      name             = string<br/>      event_source_arn = optional(string)<br/>      # (Optional) Source event bus ARN. Defaults to the event bus created by this unit.<br/>      description        = optional(string)<br/>      event_pattern      = optional(string)<br/>      retention_days     = optional(number)<br/>      kms_key_identifier = optional(string)<br/>    })), {})<br/><br/>    connections = optional(map(object({<br/>      region             = optional(string)<br/>      name               = string<br/>      authorization_type = string<br/>      description        = optional(string)<br/>      kms_key_identifier = optional(string)<br/><br/>      auth_parameters = object({<br/>        api_key = optional(object({<br/>          key   = string<br/>          value = string<br/>        }))<br/>        basic = optional(object({<br/>          username = string<br/>          password = string<br/>        }))<br/>        connectivity_parameters = optional(object({<br/>          resource_parameters = object({<br/>            resource_configuration_arn = string<br/>          })<br/>        }))<br/>        invocation_http_parameters = optional(object({<br/>          body = optional(list(object({<br/>            key             = optional(string)<br/>            value           = optional(string)<br/>            is_value_secret = optional(bool)<br/>          })), [])<br/>          header = optional(list(object({<br/>            key             = optional(string)<br/>            value           = optional(string)<br/>            is_value_secret = optional(bool)<br/>          })), [])<br/>          query_string = optional(list(object({<br/>            key             = optional(string)<br/>            value           = optional(string)<br/>            is_value_secret = optional(bool)<br/>          })), [])<br/>        }))<br/>        oauth = optional(object({<br/>          authorization_endpoint = string<br/>          http_method            = string<br/>          client_parameters = optional(object({<br/>            client_id     = string<br/>            client_secret = string<br/>          }))<br/>          oauth_http_parameters = object({<br/>            body = optional(list(object({<br/>              key             = optional(string)<br/>              value           = optional(string)<br/>              is_value_secret = optional(bool)<br/>            })), [])<br/>            header = optional(list(object({<br/>              key             = optional(string)<br/>              value           = optional(string)<br/>              is_value_secret = optional(bool)<br/>            })), [])<br/>            query_string = optional(list(object({<br/>              key             = optional(string)<br/>              value           = optional(string)<br/>              is_value_secret = optional(bool)<br/>            })), [])<br/>          })<br/>        }))<br/>      })<br/><br/>      invocation_connectivity_parameters = optional(object({<br/>        resource_parameters = object({<br/>          resource_configuration_arn = string<br/>        })<br/>      }))<br/>    })), {})<br/><br/>    api_destinations = optional(map(object({<br/>      region                 = optional(string)<br/>      name                   = string<br/>      invocation_endpoint    = string<br/>      http_method            = string<br/>      connection_arn         = optional(string)<br/>      connection_custom_name = optional(string)<br/>      # (Optional) Key in connections. Used when connection_arn is omitted.<br/>      description                      = optional(string)<br/>      invocation_rate_limit_per_second = optional(number)<br/>    })), {})<br/><br/>    endpoints = optional(map(object({<br/>      region      = optional(string)<br/>      name        = string<br/>      description = optional(string)<br/>      role_arn    = optional(string)<br/>      event_bus = list(object({<br/>        event_bus_arn = string<br/>      }))<br/>      replication_config = optional(object({<br/>        state = optional(string)<br/>      }))<br/>      routing_config = object({<br/>        failover_config = object({<br/>          primary = object({<br/>            health_check = optional(string)<br/>          })<br/>          secondary = object({<br/>            route = optional(string)<br/>          })<br/>        })<br/>      })<br/>    })), {})<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_eventbridge_bus_arns"></a> [eventbridge\_bus\_arns](#output\_eventbridge\_bus\_arns) | The Amazon Resource Name (ARN) of the event bus. |
| <a name="output_eventbridge_bus_tags_all"></a> [eventbridge\_bus\_tags\_all](#output\_eventbridge\_bus\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_eventbridge_bus_names"></a> [eventbridge\_bus\_names](#output\_eventbridge\_bus\_names) | The name of the event bus. |
| <a name="output_eventbridge_bus_policy_ids"></a> [eventbridge\_bus\_policy\_ids](#output\_eventbridge\_bus\_policy\_ids) | The name of the EventBridge event bus. |
| <a name="output_eventbridge_rule_ids"></a> [eventbridge\_rule\_ids](#output\_eventbridge\_rule\_ids) | The rule IDs. Include the event bus name for rules outside the default event bus. |
| <a name="output_eventbridge_rule_names"></a> [eventbridge\_rule\_names](#output\_eventbridge\_rule\_names) | The names of the rules. |
| <a name="output_eventbridge_bus_regions"></a> [eventbridge\_bus\_regions](#output\_eventbridge\_bus\_regions) | The Regions where the event buses are managed. |
| <a name="output_eventbridge_archive_arns"></a> [eventbridge\_archive\_arns](#output\_eventbridge\_archive\_arns) | The Amazon Resource Names (ARNs) of the archives. |
| <a name="output_eventbridge_connection_arns"></a> [eventbridge\_connection\_arns](#output\_eventbridge\_connection\_arns) | The Amazon Resource Names (ARNs) of the connections. |
| <a name="output_eventbridge_connection_secret_arns"></a> [eventbridge\_connection\_secret\_arns](#output\_eventbridge\_connection\_secret\_arns) | The Secrets Manager secret ARNs associated with the connections. |
| <a name="output_eventbridge_api_destination_arns"></a> [eventbridge\_api\_destination\_arns](#output\_eventbridge\_api\_destination\_arns) | The Amazon Resource Names (ARNs) of the API destinations. |
| <a name="output_eventbridge_endpoint_arns"></a> [eventbridge\_endpoint\_arns](#output\_eventbridge\_endpoint\_arns) | The Amazon Resource Names (ARNs) of the global endpoints. |
| <a name="output_eventbridge_endpoint_urls"></a> [eventbridge\_endpoint\_urls](#output\_eventbridge\_endpoint\_urls) | The URLs of the global endpoints. |
| <a name="output_eventbridge_rule_arns"></a> [eventbridge\_rule\_arns](#output\_eventbridge\_rule\_arns) | The Amazon Resource Name (ARN) of the rule. |
| <a name="output_eventbridge_rule_tags_all"></a> [eventbridge\_rule\_tags\_all](#output\_eventbridge\_rule\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |

## Quick Start

The project is under active development, and we welcome all contributors! 🎉
  
Before you start, please review our [Contributor Guidelines](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) to understand the expectations and processes.
  
Follow these steps to get started:
  
---
  
### 1. **Fork the Repository**
- Click the **"Fork"** button on the repository's GitHub page to create a copy under your GitHub account.

> [!TIP]
> If you're new to GitHub, check out the [GitHub Docs](https://docs.github.com/en/get-started) to familiarize yourself with key concepts like forking, branching, and pull requests.
  
### 2. **Clone the Fork**
- Clone your fork to your local machine using:
  ```bash
  git clone https://github.com/<your-username>/<repository-name>.git
  ```
  
### 3. **Create a Branch**
- Create a new branch for your contribution:
  ```bash
  git checkout -b your-feature-name
  ```
  
### 4. **Make Changes**
- Implement your changes in the codebase.
- Ensure you follow the project's style guide and standards.
  
> [!WARNING]
> Always adhere to the project's coding standards and best practices outlined in the [CONTRIBUTING.md](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) file.
    
### 5. **Test Your Changes**
- Run tests to verify your changes locally.
- Follow any project-specific testing instructions.
    
### 6. **Commit Your Changes**
- Stage and commit your changes with a clear and concise message:
  ```bash
  git add .
  git commit -m "Add description of the change"
  ```

> [!NOTE]
> Use meaningful commit messages in the present tense (e.g., "Add feature X" instead of "Added feature X").
  
### 7. **Push Your Branch**
- Push your branch to your fork:
  ```bash
  git push origin your-feature-name
  ```
    
### 8. **Open a Pull Request (PR)**
- Navigate to the original repository and click the **"New Pull Request"** button.
- Select your branch and submit your PR following the [Pull Request template](https://github.com/thecloudsolutions/.github/blob/main/.github/PULL_REQUEST_TEMPLATE/pull_request_template.md).
- Use keywords like `Closes #123` to link your PR to a related issue.
  
### **🎉 Congratulations, you’ve made your first contribution! 🎉**  
We appreciate your effort and look forward to reviewing your work.

## About Us

**Cloud Solutions: Innovating Open Source for AWS & DevOps**

Cloud Solutions creates and maintains free, open-source tools to help startups thrive in the AWS Cloud and DevOps space. Our mission is to make advanced technology accessible to businesses of all sizes.

With years of experience and a commitment to innovation, we design solutions that simplify workflows, encourage collaboration, and drive growth - removing cost barriers along the way. Every contribution brings us closer to a future where technology empowers all.

Your support makes everything we do possible.

Thank you for being part of our journey to empower innovation and build a stronger Open Source future!

## Contributing

The project is under active development, and we welcome all contributors! 🎉 

Before you start, please review our [Contributor Guidelines](CONTRIBUTING.md) to understand the expectations and processes.

## Blog

Link to our [blog](https://thecloudsolutions.com/blog), where you can explore in-depth articles. Gain valuable insights and expert analysis on AWS cloud solution strategies and trends.

## License

The project is 100% Open Source and licensed under the [APACHE2](LICENSE).

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2020-2026 [Cloud Solutions](https://thecloudsolutions.com)

[banner]: https://github.com/thecloudsolutions/.github/blob/main/profile/banner.png