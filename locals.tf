
##########################################
#      DECLARANDO TAGS OBLIGATORIOS      #
##########################################

locals {
  mandatory_tags = {
    Project     = var.project,
    Owner       = var.owner,
    Environment = var.env
  }
}
