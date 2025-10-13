variable "business_unit"{
 description = "This is for Business Unit Name specification"
 type = string
 default = "SAP"

}

variable "environment"{
description = "Enviorment Details"
type = string
default = "dev"

}


variable "resource_group_name"{
    description = "resource group name is"
    type = string
    default = "rg-dev-test01"

}

variable "resource_group_name_location" {
    type = string
    default = "westeurope"
}