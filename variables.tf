variable "workload" {
  description = "Short workload or application name used in CAF naming (query-<workload>-<environment>[-region][-instance])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}


variable "resource_group_name" {
  description = "Resource group that owns this Azure Monitor resource."
  type        = string
}

variable "name_override" {
  description = "Explicit resource name in place of the generated name."
  type        = string
  default     = null
  validation {
    condition     = var.name_override == null ? true : trimspace(var.name_override) != ""
    error_message = "name_override cannot be blank."
  }
}

variable "enabled" {
  description = "Enable the resource without changing its Terraform address."
  type        = bool
  default     = true
  nullable    = false
}

variable "tags" {
  description = "Tags merged over the workload, environment and Terraform defaults."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "rule_name" {
  description = "Unique rule suffix such as high-cpu."
  type        = string
  nullable    = false
  validation {
    condition     = can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", var.rule_name))
    error_message = "Use alphanumeric words separated by single hyphens."
  }
}

variable "description" {
  description = "Explanation included with the alert."
  type        = string
  default     = null
}

variable "action_group_ids" {
  description = "Action group resource IDs notified by this rule."
  validation {
    condition     = alltrue([for id in var.action_group_ids : can(regex("(?i)^/subscriptions/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/resourcegroups/[^/]+/providers/microsoft[.]insights/actiongroups/[^/]+$", id))]) && length(distinct([for id in var.action_group_ids : lower(id)])) == length(var.action_group_ids)
    error_message = "Supply unique Microsoft.Insights action group IDs."
  }
  type     = list(string)
  default  = []
  nullable = false
}


variable "enable_default_tags" {
  description = "Include standard management tags."
  type        = bool
  default     = true
  nullable    = false
}
variable "severity" {
  description = "Azure severity from 0 (critical) to 4 (verbose)."
  type        = number
  default     = 2
  nullable    = false
  validation {
    condition     = contains([0, 1, 2, 3, 4], var.severity)
    error_message = "severity must be an integer from 0 to 4."
  }
}


variable "scope_id" {
  description = "Log Analytics workspace or monitored resource ID."
  type        = string
  nullable    = false
}

variable "location" {
  description = "Region of the scheduled rule."
  type        = string
  nullable    = false
}

variable "query" {
  description = "Kusto query to evaluate."
  type        = string
  nullable    = false
  validation {
    condition     = trimspace(var.query) != ""
    error_message = "A nonempty KQL query is required."
  }
}

variable "threshold" {
  description = "Trigger threshold."
  type        = number
  nullable    = false
}

variable "operator" {
  description = "Comparison operator."
  type        = string
  default     = "GreaterThan"
  nullable    = false
}

variable "time_aggregation_method" {
  description = "Aggregate matching rows or a numeric measure."
  type        = string
  default     = "Count"
  nullable    = false
}

variable "metric_measure_column" {
  description = "Numeric result column for aggregations other than Count."
  type        = string
  default     = null
  validation {
    condition     = (var.time_aggregation_method == "Count") == (var.metric_measure_column == null)
    error_message = "Specify a numeric measure only for non-Count aggregation."
  }
}

variable "evaluation_frequency" {
  description = "ISO 8601 evaluation interval."
  type        = string
  default     = "PT5M"
  nullable    = false
}

variable "window_duration" {
  description = "ISO 8601 query window."
  type        = string
  default     = "PT5M"
  nullable    = false
}

variable "failing_periods" {
  description = "Number of failing periods required within the evaluation history."
  type        = object({ minimum = number, total = number })
  default     = { minimum = 1, total = 1 }
  nullable    = false
  validation {
    condition     = var.failing_periods.minimum >= 1 && var.failing_periods.minimum <= var.failing_periods.total && var.failing_periods.total <= 6 && floor(var.failing_periods.minimum) == var.failing_periods.minimum && floor(var.failing_periods.total) == var.failing_periods.total
    error_message = "Specify integer counts with 1 <= minimum <= total <= 6."
  }
}

variable "skip_query_validation" {
  description = "Allow rules before the target table receives its first events."
  type        = bool
  default     = false
  nullable    = false
}

variable "auto_mitigation_enabled" {
  description = "Resolve when the condition clears."
  type        = bool
  default     = true
  nullable    = false
}

variable "custom_properties" {
  description = "Properties included in notifications."
  type        = map(string)
  default     = {}
  nullable    = false
}
