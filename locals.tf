locals {
  owners = var.business_unit
  environment = var.environment
  resource_name_prefix = "${var.environment}-${var.business_unit}"
  common_tags = {

    owners = local.owners
    environment = local.environment
  }
  
}