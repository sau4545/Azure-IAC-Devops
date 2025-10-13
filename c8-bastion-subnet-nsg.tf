# resource "azurerm_subnet" "bastionsubnet" {
#     depends_on = [ azurerm_virtual_network.rgvnet01 ]
#     name = var.linuxvmbastion_subnet
#     resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#     virtual_network_name = azurerm_virtual_network.rgvnet01.name
#     address_prefixes = var.linuxvmbastion_subnet_address_space
  
# }

# resource "azurerm_network_security_group" "bastionsubnetnsg01" {
#   name = "${var.bastion_subnet}-nsg"
#   location = azurerm_resource_group.rgsimplyfy01.location
#   resource_group_name = azurerm_resource_group.rgsimplyfy01.name
  
# }

# resource "azurerm_subnet_network_security_group_association" "bastionsubnetassociationnsg01" {

#   subnet_id = azurerm_subnet.bastionsubnet.id
#   network_security_group_id = azurerm_network_security_group.bastionsubnetnsg01.id
  
# }

# locals {
#   bastion_inbound_ports_map = {

#     "120" : "22",
#     "130" : "3389"
#   }
# }

# resource "azurerm_network_security_rule" "bastion_nsg_ports_bound" {
#     for_each = local.bastion_inbound_ports_map
#     name = "rule-port-${each.value}"
#     priority = each.key
#     direction = "Inbound"
#     access = "Allow"
#     protocol = "Tcp"
#     source_port_range = "*"
#     destination_port_range = each.value
#     source_address_prefix = "*"
#     destination_address_prefix = "*"
#     resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#     network_security_group_name = azurerm_network_security_group.bastionsubnetnsg01.name
  
# }