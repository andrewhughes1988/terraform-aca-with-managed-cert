resource "azurerm_container_app_environment" "environment" {
  name                           = var.environment_name
  location                       = var.location
  resource_group_name            = var.resource_group_name
  log_analytics_workspace_id     = var.log_analytics_workspace_id
  logs_destination               = "log-analytics"
  internal_load_balancer_enabled = false
  tags                           = var.tags
}

resource "azurerm_container_app" "container_app" {
  name                         = var.container_app_name
  resource_group_name          = var.resource_group_name
  container_app_environment_id = azurerm_container_app_environment.environment.id
  revision_mode                = "Single"
  tags                         = var.tags

  ingress {
    allow_insecure_connections = false
    external_enabled           = var.external_enabled
    target_port                = var.target_port
    transport                  = "auto"

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  dynamic "registry" {
    for_each = var.registry_server != "" ? [1] : []
    content {
      server               = var.registry_server
      username             = var.registry_username
      password_secret_name = var.registry_password != "" ? "registry-password" : null
    }
  }

  dynamic "secret" {
    for_each = var.registry_password != "" ? [1] : []
    content {
      name  = "registry-password"
      value = var.registry_password
    }
  }

  template {
    cooldown_period_in_seconds       = 300
    max_replicas                     = 1
    min_replicas                     = 0
    polling_interval_in_seconds      = 30
    termination_grace_period_seconds = 0

    container {
      name   = var.container_app_name
      image  = var.container_image
      cpu    = var.container_cpu
      memory = var.container_memory

      liveness_probe {
        failure_count_threshold = 3
        initial_delay           = 0
        interval_seconds        = 10
        port                    = var.target_port
        timeout                 = 5
        transport               = "TCP"
      }

      readiness_probe {
        failure_count_threshold = 48
        initial_delay           = 0
        interval_seconds        = 5
        port                    = var.target_port
        success_count_threshold = 1
        timeout                 = 5
        transport               = "TCP"
      }

      startup_probe {
        failure_count_threshold = 240
        initial_delay           = 1
        interval_seconds        = 1
        port                    = var.target_port
        timeout                 = 3
        transport               = "TCP"
      }
    }

    http_scale_rule {
      name                = "http-scaler"
      concurrent_requests = "10"
    }
  }
}

resource "azurerm_monitor_action_group" "action_group" {
  count               = var.alert_email != "" ? 1 : 0
  name                = "${var.container_app_name}-action-group"
  resource_group_name = var.resource_group_name
  short_name          = substr(replace(var.container_app_name, "-", ""), 0, 12)
  location            = "global"

  email_receiver {
    name                    = "email-alert"
    email_address           = var.alert_email
    use_common_alert_schema = true
  }

  tags = var.tags
}

resource "azurerm_monitor_metric_alert" "metric_alert" {
  count               = var.alert_email != "" ? 1 : 0
  name                = "${var.container_app_name}-replica-alert"
  resource_group_name = var.resource_group_name
  scopes              = [azurerm_container_app.container_app.id]
  severity            = 3
  frequency           = "PT30M"
  window_size         = "PT1H"

  criteria {
    metric_namespace = "Microsoft.App/containerApps"
    metric_name      = "Replicas"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 0
  }

  action {
    action_group_id = azurerm_monitor_action_group.action_group[0].id
  }

  tags = var.tags
}
