

variable "vnet_name" {
 description = "Vnet name creation"
 type = string
 default = "vnetapp01"

}

variable "vnet_address_space" {
    description = "vnet address space name"
    type = list(string)
    default = [ "10.0.0.0/16" ]
}


#subnet according to their Enviornment



#subnet according to their Enviornment



variable "bastion_subnet"{
    description = "subnet creation for appserver"
    type = string
    default = "BastionSubnet"
}

variable "bastion_subnet_address_space"{
    description = "Bastion address space addressspace details"
    type = list(string)
    default = [ "10.0.4.0/24" ]
}



variable "azure_nic_card" {

    description = "Linux server with nic card name"
    type = string
    default = "weblix-nic"
}

# variable "linux_vm_count" {

#     description = "Linux server name"
#     type = map(any)
#     default = {
#         "vm1" = "1022",
#         "vm2" = "2022"
#     }
# }

#variable for inbound node port count

# variable "lb_inbound_nat_ports" {
#   description = "Web LB Inbound NAT Ports List"
#   type = list(string)
#   default = ["1022", "2022", "3022", "4022", "5022"]
# }