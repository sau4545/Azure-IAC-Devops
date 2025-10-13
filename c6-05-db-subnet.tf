resource "azurerm_subnet" "rgdbsubnet" {
    depends_on = [ azurerm_virtual_network.rgvnet01 ]
    name = var.dbserver-subnet
    resource_group_name = azurerm_resource_group.rgsimplyfy01.name
    virtual_network_name = azurerm_virtual_network.rgvnet01.name
    address_prefixes = var.dbserver_subnet_address_space
  
}

resource "azurerm_network_security_group" "dbsubnetnsg01" {
  name = "${var.dbserver-subnet}-nsg"
  location = azurerm_resource_group.rgsimplyfy01.location
  resource_group_name = azurerm_resource_group.rgsimplyfy01.name
  
}

resource "azurerm_subnet_network_security_group_association" "subnetassociationnsg01" {
  depends_on = [ azurerm_network_security_rule.db_nsg_ports_bound ]
  subnet_id = azurerm_subnet.rgdbsubnet.id
  network_security_group_id = azurerm_network_security_group.dbsubnetnsg01.id
  
}

locals {
  db_inbound_ports_map = {

    "100" : "80",
    "110" : "443"
    "120" : "22"
  }
}

resource "azurerm_network_security_rule" "db_nsg_ports_bound" {
    for_each = local.db_inbound_ports_map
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
    network_security_group_name = azurerm_network_security_group.websubnetnsg01.name
  
}