variable "appserver_subnet"{
    description = "subnet creation for appserver"
    type = string
    default = "appsubnet"
}

variable "appserver_subnet_address_space"{

    description = "app server addressspace details"
    type = list(string)
    default = [ "10.0.2.0/24" ]
}
