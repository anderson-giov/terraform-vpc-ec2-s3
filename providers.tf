
provider "aws" {
  region = var.primary_region

  #####################################
  #     PERFIL USER CREADO EN AWS     #
  #####################################
  profile = "terraform-user"

  #####################################
  #     USOS DE TAGS OBLIGATORIOS     #
  #####################################
  default_tags {
    tags = local.mandatory_tags
  }

}
