resource "aws_athena_capacity_reservation" "athena_capacity_reservations" {
  for_each = var.athena_capacity_reservations

  name        = each.value.name
  target_dpus = each.value.target_dpus
  region      = each.value.region
  tags        = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

