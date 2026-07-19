variable "route_table_name" {
  type        = string
  description = "The name of the Route Table"
}

variable "route_name" {
  type        = string
  description = "The name of the Route"
  default     = "internet-route"
}

variable "resource_group_name" {
  type        = string
  description = "The resource group name"
}

variable "location" {
  type        = string
  description = "The Azure location"
}

variable "address_prefix" {
  type        = string
  description = "The destination address prefix"
  default     = "0.0.0.0/0"
}

variable "next_hop_type" {
  type        = string
  description = "The next hop type (e.g. Internet, VirtualAppliance)"
  default     = "Internet"
}

variable "next_hop_in_ip_address" {
  type        = string
  description = "The IP address of the next hop (if next_hop_type is VirtualAppliance)"
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}
