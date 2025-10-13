resource "azurerm_public_ip" "webserver-pip" {

  name = "${local.resource_name_prefix}-web-linux-pip01"
  resource_group_name = azurerm_resource_group.rgsimplyfy01.name
  location = azurerm_resource_group.rgsimplyfy01.location
  allocation_method = "Static"
  sku = "Standard"
  
}