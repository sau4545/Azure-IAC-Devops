# resource "azurerm_public_ip" "bastion-host-publicip" {
#   name                = "${local.resource_name_prefix}-bastion-host-publicip"
#   resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#   location            = azurerm_resource_group.rgsimplyfy01.location
#   allocation_method   = "Static"
#   sku = "Standard"
  
# }

# resource "azurerm_network_interface" "bastionhost-linuxvm-nic" {
#   name = "${local.resource_name_prefix}-bastionhost-linuxvm-nic"
#   location = azurerm_resource_group.rgsimplyfy01.location
#   resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#     ip_configuration {
#         name = "bastionhost-ip-1"
#         subnet_id = azurerm_subnet.bastionsubnet.id
#         private_ip_address_allocation = "Dynamic"
#         public_ip_address_id = azurerm_public_ip.bastion-host-publicip.id 
#     }
  
# }

# resource "azurerm_linux_virtual_machine" "bastionhost-linuxvm" {
#   name = "${local.resource_name_prefix}-bastionhost-linuxvm"
#   resource_group_name = azurerm_resource_group.rgsimplyfy01.name
#   location = azurerm_resource_group.rgsimplyfy01.location
#   size = "Standard_B1ms"
#   admin_username = "adminuser01"
#   network_interface_ids = [ azurerm_network_interface.bastionhost-linuxvm-nic.id ]
#   admin_ssh_key {
#     username = "adminuser01"
#     public_key = file("${path.module}/ssh-keys/terraform-azure.pub")
#   }
#   os_disk {
#     caching = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }
#  source_image_reference {
#   publisher = "Canonical"
#   offer     = "0001-com-ubuntu-server-jammy"
#   sku       = "22_04-lts"
#   version   = "latest"
# }
  
# }