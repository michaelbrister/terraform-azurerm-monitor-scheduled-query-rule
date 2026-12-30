# Azure Monitor scheduled query rule

Creates an AzureRM v2 scheduled KQL alert. Count rows or select a numeric result column. Query validation is enabled by default. Mocked plans cannot check KQL against live tables.

## Example

Replace the sample IDs with outputs from the resources in your stack.

```hcl
module "scheduled_query_rule" {
  source              = "../../terraform-azurerm-monitor-scheduled-query-rule"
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
```

Terraform 1.9+ and AzureRM ~> 4.81 are required. Configure the provider in the caller. The module exports `id` and `name`. Use `name_override` for a custom name. Run `cd test && go test -count=1 ./...` for provider-free input checks and mocked plans. Set `TERRATEST_OFFLINE=true` to skip provider checks. No test deploys to Azure.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_monitor_scheduled_query_rules_alert_v2.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_scheduled_query_rules_alert_v2) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_action_group_ids"></a> [action\_group\_ids](#input\_action\_group\_ids) | Action group resource IDs notified by this rule. | `list(string)` | `[]` | no |
| <a name="input_auto_mitigation_enabled"></a> [auto\_mitigation\_enabled](#input\_auto\_mitigation\_enabled) | Resolve when the condition clears. | `bool` | `true` | no |
| <a name="input_custom_properties"></a> [custom\_properties](#input\_custom\_properties) | Properties included in notifications. | `map(string)` | `{}` | no |
| <a name="input_description"></a> [description](#input\_description) | Explanation included with the alert. | `string` | `null` | no |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | Include standard management tags. | `bool` | `true` | no |
| <a name="input_enabled"></a> [enabled](#input\_enabled) | Enable the resource without changing its Terraform address. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_evaluation_frequency"></a> [evaluation\_frequency](#input\_evaluation\_frequency) | ISO 8601 evaluation interval. | `string` | `"PT5M"` | no |
| <a name="input_failing_periods"></a> [failing\_periods](#input\_failing\_periods) | Number of failing periods required within the evaluation history. | `object({ minimum = number, total = number })` | <pre>{<br/>  "minimum": 1,<br/>  "total": 1<br/>}</pre> | no |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Region of the scheduled rule. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_metric_measure_column"></a> [metric\_measure\_column](#input\_metric\_measure\_column) | Numeric result column for aggregations other than Count. | `string` | `null` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Explicit resource name in place of the generated name. | `string` | `null` | no |
| <a name="input_operator"></a> [operator](#input\_operator) | Comparison operator. | `string` | `"GreaterThan"` | no |
| <a name="input_query"></a> [query](#input\_query) | Kusto query to evaluate. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group that owns this Azure Monitor resource. | `string` | n/a | yes |
| <a name="input_rule_name"></a> [rule\_name](#input\_rule\_name) | Unique rule suffix such as high-cpu. | `string` | n/a | yes |
| <a name="input_scope_id"></a> [scope\_id](#input\_scope\_id) | Log Analytics workspace or monitored resource ID. | `string` | n/a | yes |
| <a name="input_severity"></a> [severity](#input\_severity) | Azure severity from 0 (critical) to 4 (verbose). | `number` | `2` | no |
| <a name="input_skip_query_validation"></a> [skip\_query\_validation](#input\_skip\_query\_validation) | Allow rules before the target table receives its first events. | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags merged over the workload, environment and Terraform defaults. | `map(string)` | `{}` | no |
| <a name="input_threshold"></a> [threshold](#input\_threshold) | Trigger threshold. | `number` | n/a | yes |
| <a name="input_time_aggregation_method"></a> [time\_aggregation\_method](#input\_time\_aggregation\_method) | Aggregate matching rows or a numeric measure. | `string` | `"Count"` | no |
| <a name="input_window_duration"></a> [window\_duration](#input\_window\_duration) | ISO 8601 query window. | `string` | `"PT5M"` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (query-<workload>-<environment>[-region][-instance]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Id. |
| <a name="output_name"></a> [name](#output\_name) | Name. |
<!-- END_TF_DOCS -->