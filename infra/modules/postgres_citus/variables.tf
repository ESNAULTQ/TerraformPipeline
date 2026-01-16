variable "resource_group_name" { type = string }
variable "location" { type = string }

variable "name" { type = string }

variable "admin_user" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "allow_azure_services" {
  type    = bool
  default = true
}

variable "my_public_ip" {
  type    = string
  default = null
}
