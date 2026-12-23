variable "vnets" {}
variable "subnets" {}
variable "nics" {}
variable "nsgs" {}
variable "nsg-asso" {}
variable "pips" {}
variable "nat_public_ip_associations" {}

variable "nat_subnet_associations" {}

variable "nics" {
  type = any
}



