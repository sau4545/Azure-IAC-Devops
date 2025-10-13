resource "azurerm_subnet" "rgappsubnet" {
    depends_on = [ azurerm_virtual_network.rgvnet01 ]
    name = var.appserver_subnet
    resource_group_name = azurerm_resource_group.rgsimplyfy01.name
    virtual_network_name = azurerm_virtual_network.rgvnet01.name
    address_prefixes = var.appserver_subnet_address_space
  
}

resource "azurerm_network_security_group" "appsubnetnsg01" {
  name = "${var.appserver_subnet}-nsg"
  location = azurerm_resource_group.rgsimplyfy01.location
  resource_group_name = azurerm_resource_group.rgsimplyfy01.name
  
}

resource "azurerm_subnet_network_security_group_association" "subnetassociationnsg01" {
  depends_on = [ azurerm_network_security_rule.app_nsg_ports_bound ]
  subnet_id = azurerm_subnet.rgappsubnet.id
  network_security_group_id = azurerm_network_security_group.appsubnetnsg01.id
  
}

locals {
  app_inbound_ports_map = {

    "100" : "80",
    "110" : "443"
    "120" : "22"
  }
}

resource "azurerm_network_security_rule" "app_nsg_ports_bound" {
    for_each = local.app_inbound_ports_map
    name = "rule-port-${each.value}"
    priority = each.key
    direction = "Inbound"
    access = "Allow"
    protocol = "Tcp"
    source_port_range = "*"
    destination_port_range = each.value
    source_address_prefix = "*"
    destination_address_prefix = "*"
    resource_group_name = azurerm_resource_group.rgsimplyfy01.name
    network_security_group_name = azurerm_network_security_group.appsubnetnsg01.name
  
}