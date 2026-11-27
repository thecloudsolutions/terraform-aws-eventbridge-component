variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed."
}

variable "arn" {
  type        = string
  description = "(Required) The Amazon Resource Name (ARN) of the target."
}

variable "rule" {
  type        = string
  description = "(Required) The name of the rule you want to add targets to."
}

variable "appsync_target" {
  type = object({
    graphql_operation = optional(string)
  })
  default     = null
  description = "(Optional) Parameters used to invoke an AppSync GraphQL API mutation."
}

variable "batch_target" {
  type = object({
    job_definition = string
    # (Required) The ARN or name of the job definition to use if the event target is an AWS Batch job. This job definition must already exist.
    job_name = string
    # (Required) The name to use for t qhis execution of the job, if the target is an AWS Batch job.
    array_size = optional(number)
    # (Optional) The size of the array, if this is an array batch job. Valid values are integers between 2 and 10,000.
    job_attempts = optional(number)
    # (Optional) The number of times to attempt to retry, if the job fails. Valid values are 1 to 10.
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke an Amazon Batch Job. Documented below. A maximum of 1 are allowed."
}

variable "dead_letter_config" {
  type = object({
    arn = optional(string)
    # (Optional) - ARN of the SQS queue specified as the target for the dead-letter queue.
  })
  default     = null
  description = "(Optional) Parameters used when you are providing a dead letter config. Documented below. A maximum of 1 are allowed."
}

variable "ecs_target" {
  type = object({
    task_definition_arn = string
    # (Required) The ARN of the task definition to use if the event target is an Amazon ECS cluster.

    capacity_provider_strategy = optional(set(object({
      capacity_provider = string
      # (Required) Short name of the capacity provider.
      weight = optional(number)
      # (Optional) The weight value designates the relative percentage of the total number of tasks launched that should use the specified capacity provider. The weight value is taken into consideration after the base value, if defined, is satisfied.
      base = optional(number)
      # (Optional) The base value designates how many tasks, at a minimum, to run on the specified capacity provider. Only one capacity provider in a capacity provider strategy can have a base defined. Defaults to 0.
    })), [])

    enable_ecs_managed_tags = optional(bool)
    # (Optional) Specifies whether to enable Amazon ECS managed tags for the task.
    enable_execute_command = optional(bool)
    # (Optional) Whether or not to enable the execute command functionality for the containers in this task. If true, this enables execute command functionality on all containers in the task.
    group = optional(string)
    # (Optional) Specifies an ECS task group for the task. The maximum length is 255 characters.
    launch_type = optional(string)
    # (Optional) Specifies the launch type on which your task is running. The launch type that you specify here must match one of the launch type (compatibilities) of the target task. Valid values include: EC2, EXTERNAL, or FARGATE.

    network_configuration = optional(object({
      subnets = set(string)
      # (Required) The subnets associated with the task or service.
      security_groups = optional(set(string))
      # (Optional) The security groups associated with the task or service. If you do not specify a security group, the default security group for the VPC is used.
      assign_public_ip = optional(bool)
      # (Optional) Assign a public IP address to the ENI (Fargate launch type only). Valid values are true or false. Defaults to false.
    }))
    # (Optional) Use this if the ECS task uses the awsvpc network mode. This specifies the VPC subnets and security groups associated with the task, and whether a public IP address is to be used. Required if launch_type is FARGATE because the awsvpc mode is required for Fargate tasks.

    ordered_placement_strategy = optional(list(object({
      type = string
      # (Required) Type of placement strategy. The only valid values at this time are binpack, random and spread.
      field = optional(string)
      # (Optional) The field to apply the placement strategy against. For the spread placement strategy, valid values are instanceId (or host, which has the same effect), or any platform or custom attribute that is applied to a container instance, such as attribute:ecs.availability-zone. For the binpack placement strategy, valid values are cpu and memory.
    })), [])
    # (Optional) An array of placement strategy objects to use for the task. You can specify a maximum of five strategy rules per task.

    placement_constraint = optional(set(object({
      type = string
      # (Required) Type of constraint. The only valid values at this time are memberOf and distinctInstance.
      expression = optional(string)
      # (Optional) Cluster Query Language expression to apply to the constraint. Does not need to be specified for the distinctInstance type. For more information, see Cluster Query Language in the Amazon EC2 Container Service Developer Guide.
    })), [])

    platform_version = optional(string)
    # (Optional) Specifies the platform version for the task. Specify only the numeric portion of the platform version, such as 1.1.0. This is used only if LaunchType is FARGATE. For more information about valid platform versions, see AWS Fargate Platform Versions.
    propagate_tags = optional(string)
    # (Optional) Specifies whether to propagate the tags from the task definition to the task. If no value is specified, the tags are not propagated. Tags can only be propagated to the task during task creation. The only valid value is: TASK_DEFINITION.
    task_count = optional(number)
    # (Optional) The number of tasks to create based on the TaskDefinition. Defaults to 1.
    tags = optional(map(string))
    # (Optional) A map of tags to assign to ecs resources.
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke Amazon ECS Task. Documented below. A maximum of 1 are allowed."
}

variable "event_bus_name" {
  type        = string
  default     = null
  description = "(Optional) The name or ARN of the event bus to associate with the rule. If you omit this, the default event bus is used."
}

variable "force_destroy" {
  type        = bool
  default     = null
  description = "(Optional) Used to delete managed rules created by AWS. Defaults to false."
}

variable "http_target" {
  type = object({
    header_parameters = optional(map(string))
    # (Optional) Enables you to specify HTTP headers to add to the request.
    path_parameter_values = optional(list(string))
    # (Optional) The list of values that correspond sequentially to any path variables in your endpoint ARN (for example arn:aws:execute-api:us-east-1:123456:myapi/*/POST/pets/*).
    query_string_parameters = optional(map(string))
    # (Optional) Represents keys/values of query string parameters that are appended to the invoked endpoint.
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke an API Gateway REST endpoint. Documented below. A maximum of 1 is allowed."
}

variable "input" {
  type        = string
  default     = null
  description = "(Optional) Valid JSON text passed to the target. Conflicts with input_path and input_transformer."
}

variable "input_path" {
  type        = string
  default     = null
  description = "(Optional) The value of the JSONPath that is used for extracting part of the matched event when passing it to the target. Conflicts with input and input_transformer."
}

variable "input_transformer" {
  type = object({
    input_template = string
    # (Required) Template to customize data sent to the target. Must be valid JSON. To send a string value, the string value must include double quotes. Values must be escaped for both JSON and Terraform, e.g., "\"Your string goes here.\\nA new line.\""
    input_paths = optional(map(string))
    #( Optional) Key value pairs specified in the form of JSONPath (for example, time = $.time)
    # You can have as many as 100 key-value pairs.
    # You must use JSON dot notation, not bracket notation.
    # The keys can't start with "AWS".
  })
  default     = null
  description = "(Optional) Parameters used when you are providing a custom input to a target based on certain event data. Conflicts with input and input_path."
}

variable "kinesis_target" {
  type = object({
    partition_key_path = optional(string)
    # (Optional) The JSON path to be extracted from the event and used as the partition key.
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke an Amazon Kinesis Stream. Documented below. A maximum of 1 are allowed."
}

variable "role_arn" {
  type        = string
  default     = null
  description = "(Optional) The Amazon Resource Name (ARN) of the IAM role to be used for this target when the rule is triggered. Required if ecs_target is used or target in arn is EC2 instance, Kinesis data stream, Step Functions state machine, or Event Bus in different account or region."
}

variable "run_command_targets" {
  type = list(object({
    key = string
    # (Required) Can be either tag:tag-key or InstanceIds.
    values = list(string)
    # (Required) If Key is tag:tag-key, Values is a list of tag values. If Key is InstanceIds, Values is a list of Amazon EC2 instance IDs.
  }))
  default     = []
  description = "(Optional) Parameters used when you are using the rule to invoke Amazon EC2 Run Command. Documented below. A maximum of 5 are allowed."
}

variable "redshift_target" {
  type = object({
    database = string
    # (Required) The name of the database.
    db_user = optional(string)
    # (Optional) The database user name.
    secrets_manager_arn = optional(string)
    # (Optional) The name or ARN of the secret that enables access to the database.
    sql = optional(string)
    # (Optional) The SQL statement text to run.
    statement_name = optional(string)
    # (Optional) The name of the SQL statement.
    with_event = optional(bool)
    # (Optional) Indicates whether to send an event back to EventBridge after the SQL statement runs.
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke an Amazon Redshift Statement. Documented below. A maximum of 1 are allowed."
}

variable "retry_policy" {
  type = object({
    maximum_event_age_in_seconds = optional(number)
    # (Optional) The age in seconds to continue to make retry attempts.
    maximum_retry_attempts = optional(number)
    # (Optional) maximum number of retry attempts to make before the request fails
  })
  default     = null
  description = "(Optional) Parameters used when you are providing retry policies. Documented below. A maximum of 1 are allowed."
}

variable "sqs_target" {
  type = object({
    message_group_id = optional(string)
    # (Optional) The FIFO message group ID to use as the target.
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke an Amazon SQS Queue. Documented below. A maximum of 1 are allowed."
}

variable "sagemaker_pipeline_target" {
  type = object({
    pipeline_parameter_list = optional(set(object({
      # (Optional) List of Parameter names and values for SageMaker Model Building Pipeline execution.
      name = string
      # (Required) Name of parameter to start execution of a SageMaker Model Building Pipeline.
      value = string
      # (Required) Value of parameter to start execution of a SageMaker Model Building Pipeline.
    })), [])
  })
  default     = null
  description = "(Optional) Parameters used when you are using the rule to invoke an Amazon SageMaker Pipeline. Documented below. A maximum of 1 are allowed."
}

variable "target_id" {
  type        = string
  default     = null
  description = "(Optional) The unique target assignment ID. If missing, will generate a random, unique id."
}
