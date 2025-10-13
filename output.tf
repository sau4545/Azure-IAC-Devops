output "resource_name_prefix" {
    description = "output value of refernece resource "
    value = local.resource_name_prefix
  
}

output "resource_group_name" {
    description = "output value of resource group name"
    value = azurerm_resource_group.rgsimplyfy01.name
  
}

output "resource_group_id" {
    description = "output value of resource group name"
    value = azurerm_resource_group.rgsimplyfy01.id
  
}

output "vitural_network_name" {
    depends_on = [ azurerm_resource_group.rgsimplyfy01 ]
    description = "virtual network name"
    value = azurerm_virtual_network.rgvnet01.name
  
}

output "vitural_network_id" {
    depends_on = [ azurerm_resource_group.rgsimplyfy01 ]
    description = "virtual network name"
    value = azurerm_virtual_network.rgvnet01.id
  
}

output "websubnet_name"{
 depends_on = [ azurerm_virtual_network.rgvnet01 ]
 description = "subnet name is"
 value = azurerm_subnet.rgsubnet.name

}

output "websubnet_id"{
 depends_on = [ azurerm_virtual_network.rgvnet01 ]
 description = "subnet id"
 value = azurerm_subnet.rgsubnet.id

}

output "webabbsubnet_network_security_group_name" {
    description = "networksecurity group name"
    value = azurerm_network_security_group.websubnetnsg01.name
  
}

output "webabbsubnet_network_security_group_id" {
    description = "networksecurity group id"
    value = azurerm_network_security_group.websubnetnsg01.id
  
}


output "appsubnet_name"{
 depends_on = [ azurerm_virtual_network.rgvnet01 ]
 description = "subnet name is"
 value = azurerm_subnet.rgappsubnet.name

}

output "appsubnet_id"{
 depends_on = [ azurerm_virtual_network.rgvnet01 ]
 description = "subnet id of app server"
 value = azurerm_subnet.rgappsubnet.id

}

output "appsubnet_network_security_group_name" {
    description = "networksecurity group for appserver nsg name"
    value = azurerm_network_security_group.appsubnetnsg01.name
  
}

output "appsubnet_network_security_group_id" {
    description = "networksecurity group id"
    value = azurerm_network_security_group.appsubnetnsg01.id
  
}

output "dbsubnet_name"{
 depends_on = [ azurerm_virtual_network.rgvnet01 ]
 description = "DB subnet name is"
 value = azurerm_subnet.rgdbsubnet.name

}

output "dbsubnet_id"{
 depends_on = [ azurerm_virtual_network.rgvnet01 ]
 description = "Db subnet id of app server"
 value = azurerm_subnet.rgdbsubnet.id

}

output "dbsubnet_network_security_group_name" {
    description = "networksecurity group for appserver nsg name"
    value = azurerm_network_security_group.dbsubnetnsg01.name
  
}

output "dbsubnet_network_security_group_id" {
    description = "networksecurity group id"
    value = azurerm_network_security_group.dbsubnetnsg01.id
  
}


output "virtual_machine_name" {

    description = "The virtual machine name is"
    value =  azurerm_linux_virtual_machine.weblixsservr01[each.key].name
}

output "linux_virtual_machine_name_nic_id" {
    description = "The virtual machine nic id is"
    value =  azurerm_linux_virtual_machine.weblixsservr01[*].network_interface_ids
  
}

output "azurerm_linux_virtual_machine_private_ip" {

    description = "The virtual machine private ip address is"
    #value =  azurerm_linux_virtual_machine.weblixsservr01[*].private_ip_address
    value = [for vm in azurerm_linux_virtual_machine.weblixsservr01 : vm.private_ip_address]
  
}


# output "azurerm-webapp_linux_virtual_machine" {

#     description = "The list of virtual machine private IP is"
#     #value =  azurerm_linux_virtual_machine.weblixsservr01[*].network_interface_ids
#     value = {for vm in azurerm_linux_virtual_machine.weblixsservr01 : vm.name => vm.private_ip_address}
  
# }

# output "azurerm_web_linuxserver_privateip_keys_function" {

#     description = "The virtual machine private ip address with keys function is"
#     value =  keys({for vm in azurerm_linux_virtual_machine.weblixsservr01 : vm.name => vm.private_ip_address})
  
# }

# output "azurerm_web_linuxserver_privateip_values_function" {

#     description = "The virtual machine private ip address with keys function is"
#     value =  values({for vm in azurerm_linux_virtual_machine.weblixsservr01 : vm.name => vm.private_ip_address})
  
# }

# output "web_linux_network_interface_id_list" {

#     description = "The virtual machine network interface id is"
#     value = [for vm,nic in azurerm_network_interface.web_linuxserver-nic : nic.id]
# }


output "web_linux_network_interface_id_map_count" {
  description = "value of network interface id using map and count"
  value = {for vm,nic in azurerm_network_interface.web_linuxserver-nic : vm => nic.id}
}
# output "azurerm_bastion_host" {

#     description = "azure bastion host Ip address is"
#     value = azurerm_public_ip.rgbastionpip01.ip_address
# }

# output "load_balancer_name" {

#     description = "The load balancer name is"
#     value =  azurerm_lb.web_lb.name
# }

# output "web_public_ip_address" {

#     description = "The web public ip address is"
#     value =  azurerm_public_ip.web_lppublic_ip.ip_address
# }

# output "web_lb_id" {

#     description = "The load balancer id is"
#     value =  azurerm_lb.web_lb.id
# }

# output "web_lb_frontend_ip_configuration" {

#     description = "The load balancer frontend ip configuration name is"
#     value =  [azurerm_lb.web_lb.frontend_ip_configuration]
# }