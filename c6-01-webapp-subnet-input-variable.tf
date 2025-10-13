variable "webapp_subnet"{
    description = "subnet creation for Webserver"
    type = string
    default = "websubnet"
}

variable "webapp_subnet_address_space"{

    description = "webapp server addressspace details"
    type = list(string)
    default = [ "10.0.1.0/24" ]
}