mock_provider "azurerm" {}
variables {
  workload            = "orders"
  environment         = "dev"
  rule_name           = "sample"
  resource_group_name = "rg-orders"
  action_group_ids    = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Insights/actionGroups/ag-orders"]
  scope_id            = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.OperationalInsights/workspaces/law-orders"
  location            = "eastus"
  query               = "Heartbeat | where TimeGenerated > ago(5m)"
  threshold           = 1
  operator            = "LessThan"
}

run "configuration" {
  command = plan
  assert {
    condition     = one(azurerm_monitor_scheduled_query_rules_alert_v2.this.criteria).operator == "LessThan" && one(azurerm_monitor_scheduled_query_rules_alert_v2.this.criteria).threshold == 1 && length(one(azurerm_monitor_scheduled_query_rules_alert_v2.this.action).action_groups) == 1
    error_message = "Incorrect scheduled-query-rule configuration."
  }
}
