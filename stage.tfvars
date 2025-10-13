# Environment Name
environment = "stage"

# Virtual Network Variables
vnet_name = "vnetapp01"
vnet_address_space = [ "10.0.0.0/16" ]

webapp_subnet = "websubnet"
webapp_subnet_address_space = [ "10.0.1.0/24" ]

appserver_subnet = "appsubnet"
appserver_subnet_address_space = [ "10.0.2.0/24" ]

dbserver-subnet = "dbsubnet"
dbserver_subnet_address_space = ["10.0.3.0/24"]

bastion_subnet = "bastionsubnet"
bastion_subnet_address_space = [ "10.0.4.0/24" ]

# Web Linux VM Variables
web_linuxvm_size = "Standard_B1ms"
web_linuxvm_admin_user = "adminuser01"