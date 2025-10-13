variable "dbserver-subnet" {
    description = "subnet creation for dbserver"
    type = string
    default = "dbsubnet"
}

variable "dbserver_subnet_address_space"{

    description = "dbserver server addressspace details"
    type = list(string)
    default = ["10.0.3.0/24"]
}