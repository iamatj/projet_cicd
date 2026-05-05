resource "azurerm_linux_web_app" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = var.service_plan_id
  https_only          = true

  site_config {
    app_command_line = var.app_command_line

    application_stack {
      node_version = var.node_version
    }
  }
}
