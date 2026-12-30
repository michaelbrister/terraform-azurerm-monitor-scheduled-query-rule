locals {
  generated_name = lower(join("-", compact(["query", var.workload, var.environment, var.location_short, var.instance, var.rule_name])))
  name           = coalesce(var.name_override, local.generated_name)
  tags = merge(var.enable_default_tags ? {
    Environment = var.environment
    Workload    = var.workload
    ManagedBy   = "Terraform"
  } : {}, var.tags)
}
