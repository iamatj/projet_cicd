variable "resource_group_name" {
  description = "Resource group name for the web app."
  type        = string
  default     = "rg-monapp"
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "West Europe"
}

variable "app_name" {
  description = "Azure Linux Web App name."
  type        = string
  default     = "mon-app-web"
}
