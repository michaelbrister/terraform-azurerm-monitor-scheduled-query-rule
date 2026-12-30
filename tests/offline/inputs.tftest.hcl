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

run "name" {
  command = plan
  assert {
    condition     = local.name == "query-orders-dev-sample"
    error_message = "Unexpected resource name."
  }
}
run "invalid" {
  command = plan
  variables {
    failing_periods = { minimum = 3, total = 2 }
  }
  expect_failures = [var.failing_periods]
}
