variable "rg_name" {}
variable "rg_location" {}
variable "storage_name" {}
variable "account_tier" {}
variable "account_replication_type" {}
variable "vnet_name" {}
variable "address_space" { type = list(string) }
variable "subnet_name" {}
variable "address_prefixes" {type = list(string)}
variable "public_ip" {}
variable "allocation_method" {}
variable "sku" {}
variable "network_ic" {}
variable "ipconfiguration_name" {}
variable "virtualmachine_name" {}