##############################
#     RECURSO: BUCKET S3     #
##############################

variable "project" {
  description = "Valor del proyecto para completar el nombre S3"
  type        = string
}


#################################
#     BLOQUEO PÚBLICO AL S3     #
#################################

variable "block_public_acls" {
  description = "Bloquear las ACL públicas para el bucket"
  type        = bool
}

variable "block_public_policy" {
  description = "Bloquear políticas públicas para el bucket"
  type        = bool
}

variable "ignore_public_acls" {
  description = "Ignorar ACLs públicas para el bucket"
  type        = bool
}

variable "restrict_public_buckets" {
  description = "Restringir el acceso público al bucket"
  type        = bool
}


###
### LLAMAR AL VALOR ROL ARN 
###

variable "ec2_role_arn" {
  type = string
  description = "ARN del rol IAM de EC2 para la política del bucket S3"
}


variable "enable_versioning" {
  description = "Habilitar versionado en el bucket S3"
  type        = string
}