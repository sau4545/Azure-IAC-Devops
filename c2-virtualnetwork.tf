resource "azurerm_virtual_network" "rgvnet01" {
  depends_on = [ azurerm_resource_group.rgsimplyfy01 ]
  name = "${local.resource_name_prefix}-${var.vnet_name}"
  resource_group_name = "${local.resource_name_prefix}-${var.resource_group_name}"
  address_space = var.vnet_address_space
  location = "${var.resource_group_name_location}"
  tags = local.common_tags

}