
resource "azurerm_virtual_network" "vnet" {
  for_each = var.vnets
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  tags = each.value.tags
}


resource "azurerm_subnet" "subnet" {
  for_each = var.subnets
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_network_security_group" "network_secuity"{
    for_each=var.nsgs
      name                =each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
}
resource "azurerm_network_interface_security_group_association" "network-asso" {
  for_each = var.nsg-asso

  network_interface_id      = data.azurerm_network_interface.nic[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg[each.key].id
}


resource "azurerm_public_ip" "public_ip" {
    for_each=var.pips
  name                = each.value.name
  resource_group_name = each.value.resource_group_name 
   location            =  each.value.location
  allocation_method   =  each.value.allocation_method 

  tags = {
    environment = "Preprod"
  }
}


resource "azurerm_nat_gateway_public_ip_association" "public_ip" {
  for_each = var.nat_public_ip_associations

  nat_gateway_id = data.azurerm_nat_gateway.nat[each.key].id

  public_ip_address_id = data.azurerm_public_ip.public_ip[each.key].id
}

resource "azurerm_subnet_nat_gateway_association" "subnet_nat_gateway_asso" {
  for_each = var.nat_subnet_associations

  subnet_id = data.azurerm_subnet.subnet[each.key].id

  nat_gateway_id = data.azurerm_nat_gateway.subnet_nat[each.key].id
}
resource "azurerm_network_interface" "network_interface" {
  for_each = var.nics

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.name
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = data.azurerm_public_ip.public_ip[each.key].id
  }
}
