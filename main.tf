resource "azurerm_monitor_scheduled_query_rules_alert_v2" "this" {
  name                    = local.name
  resource_group_name     = var.resource_group_name
  description             = var.description
  enabled                 = var.enabled
  tags                    = local.tags
  location                = var.location
  scopes                  = [var.scope_id]
  severity                = var.severity
  evaluation_frequency    = var.evaluation_frequency
  window_duration         = var.window_duration
  skip_query_validation   = var.skip_query_validation
  auto_mitigation_enabled = var.auto_mitigation_enabled
  criteria {
    query                   = var.query
    threshold               = var.threshold
    operator                = var.operator
    time_aggregation_method = var.time_aggregation_method
    metric_measure_column   = var.metric_measure_column
    failing_periods {
      minimum_failing_periods_to_trigger_alert = var.failing_periods.minimum
      number_of_evaluation_periods             = var.failing_periods.total
    }
  }
  dynamic "action" {
    for_each = length(var.action_group_ids) > 0 ? [var.action_group_ids] : []
    content {
      action_groups     = action.value
      custom_properties = var.custom_properties
    }
  }
}
