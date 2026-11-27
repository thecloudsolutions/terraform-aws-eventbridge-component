module "eventbridge" {
  source = "./module"

  for_each = var.eventbridge_map

  bus              = lookup(each.value, "bus", null)
  bus_policies     = lookup(each.value, "bus_policies", null)
  rules            = lookup(each.value, "rules", null)
  targets          = lookup(each.value, "targets", null)
  archives         = lookup(each.value, "archives", {})
  connections      = lookup(each.value, "connections", {})
  api_destinations = lookup(each.value, "api_destinations", {})
  endpoints        = lookup(each.value, "endpoints", {})
}
