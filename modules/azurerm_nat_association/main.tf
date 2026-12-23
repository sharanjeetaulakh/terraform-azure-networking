resource "azurerm_nat_gateway_public_ip_association" "public_ip" {
  for_each = var.nat_associations
  nat_gateway_id       = each.value.nat_gateway_id
  public_ip_address_id = each.value.public_ip_address_id
}

resource "azurerm_subnet_nat_gateway_association" "subnet_nat_gateway_asso" {
  for_each = var.nat_associations
  subnet_id      = each.value.subnet_id
  nat_gateway_id = each.value.nat_gateway_id
}

# resource "azurerm_subnet_nat_gateway_association" "subnet" {
#   for_each = var.nat_associations
#   subnet_id      = each.value.subnet_id
#   nat_gateway_id = each.value.nat_gateway_id
# }