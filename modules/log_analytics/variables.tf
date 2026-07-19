variable "workspace_name" {
  type        = string
  description = "The name of the Log Analytics Workspace"
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group to deploy into"
}

variable "location" {
  type        = string
  description = "The Azure Region to deploy resources into"
}

variable "sku" {
  type        = string
  description = "The SKU of the Log Analytics Workspace"
  default     = "PerGB2018"
}

variable "retention_in_days" {
  type        = number
  description = "The retention duration in days (e.g. 30)"
  default     = 30
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}
