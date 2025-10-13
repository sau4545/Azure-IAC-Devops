resource "azurerm_network_interface" "web_linuxserver-nic" {
  depends_on = [ azurerm_subnet.rgsubnet ]

  name = "${var.azure_nic_card}-${each.key}"
  location = azurerm_resource_group.rgsimplyfy01.location
  resource_group_name = azurerm_resource_group.rgsimplyfy01.name
  
  ip_configuration {
    name = "web-linuxvm-ip-1"
    subnet_id = azurerm_subnet.rgsubnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.webserver-pip.id

  }
}