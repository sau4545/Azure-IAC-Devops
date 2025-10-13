# resource "azurerm_public_ip" "rgbastionpip01" {
  
#   name = "${local.resource_name_prefix}-pip01"
#   resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#   location = azurerm_resource_group.rgsimplyfy01.location
#   allocation_method = "Static"
#   sku = "Standard"
  
# }



# resource "azurerm_bastion_host" "rgbastionhost01" {
#   name = "${local.resource_name_prefix}-${var.bastion_subnet}"
#   location = azurerm_resource_group.rgsimplyfy01.location
#   resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#   ip_configuration {
#     public_ip_address_id = azurerm_public_ip.rgbastionpip01.id
#     subnet_id = azurerm_subnet.bastionsubnet.id
#     name = "configuration"
#   }

# }