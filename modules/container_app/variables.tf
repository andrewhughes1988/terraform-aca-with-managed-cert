variable "environment_name" {
  type        = string
  description = "The name of the Azure Container App Environment"
}

variable "container_app_name" {
  type        = string
  description = "The name of the Azure Container App"
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group to deploy into"
}

variable "location" {
  type        = string
  description = "The Azure Region to deploy resources into"
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "The ID of the Log Analytics Workspace for Container App Environment logging"
}

variable "container_image" {
  type        = string
  description = "The container image to deploy (e.g. index.docker.io/openspeedtest/latest:latest)"
}

variable "container_cpu" {
  type        = number
  description = "The CPU allocation for the container (e.g. 0.25)"
  default     = 0.25
}

variable "container_memory" {
  type        = string
  description = "The memory allocation for the container (e.g. 0.5Gi)"
  default     = "0.5Gi"
}

variable "target_port" {
  type        = number
  description = "The port the container is listening on"
  default     = 3000
}

variable "external_enabled" {
  type        = bool
  description = "Whether the container app is exposed to the internet"
  default     = true
}

variable "registry_server" {
  type        = string
  description = "The URL of the container registry"
  default     = ""
}

variable "registry_username" {
  type        = string
  description = "The username for the container registry"
  default     = ""
}

variable "registry_password" {
  type        = string
  description = "The password for the container registry (sensitive)"
  default     = ""
  sensitive   = true
}

variable "alert_email" {
  type        = string
  description = "Email address to receive alerts (if empty, alert resources will not be created)"
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}

variable "transport_method" {
  type        = string
  description = "Ingress transport method: auto, http, http2, tcp"
  default     = "auto"
}