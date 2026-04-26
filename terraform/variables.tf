variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "location" {
  type    = string
  default = "canadacentral"
}

variable "vm_name" {
  type    = string
  default = "dual-pipeline-mini-finance-vm"
}

variable "resource_group_name" {
  type    = string
  default = "dual-pipeline-mini-finance-rg"
}

variable "ssh_public_key" {
  description = "path to ssh public key"
  default     = "~/.ssh/id_rsa.pub"
}