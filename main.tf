resource "azurerm_security_center_workspace" "security_center_workspaces" {
  for_each = var.security_center_workspaces

  scope        = each.value.scope
  workspace_id = each.value.workspace_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

