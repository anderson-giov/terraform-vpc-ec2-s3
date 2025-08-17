###########################################
#       VARIABLE PARA LA REGION AWS       #
###########################################

variable "primary_region" {
  description = "Región AWS donde se desplegará toda la infraestructura"
  type        = string
}

###########################################
#     VARIABLES PARA LOS TAG GLOBALES     #
###########################################

variable "project" {
  description = "Nombre del proyecto para etiquetas y nombrado"
  type        = string
}

variable "env" {
  description = "Ambiente (DEV, PROD, etc.)"
  type        = string
}

variable "owner" {
  description = "Responsable o propietario del proyecto"
  type        = string
}

###########################################
#     VARIABLES PARA EL MODULO NETWORKING #
###########################################

variable "vpc_cidr" {
  description = "CIDR para la VPC"
  type        = string
}

variable "availability_zones" {
  description = "Lista de zonas de disponibilidad"
  type        = list(string)
}

variable "public_subnets" {
  description = "CIDRs para las subnets públicas"
  type        = list(string)
}

variable "private_subnets" {
  description = "CIDRs para las subnets privadas"
  type        = list(string)
}

variable "nat_subnet_index" {
  description = "Índice de subnet pública para crear el NAT Gateway"
  type        = number
}

###########################################
#       VARIABLES PARA EL MODULO EC2      #
###########################################

variable "bastion_ami" {
  description = "AMI para la instancia bastion"
  type        = string
}

variable "bastion_instance_type" {
  description = "Tipo de instancia para bastion"
  type        = string
}

variable "private_ami" {
  description = "AMI para la instancia servidor privado"
  type        = string
}

variable "private_instance_type" {
  description = "Tipo de instancia para servidor privado"
  type        = string
}

variable "public_subnet_index" {
  description = "Índice de subnet pública para el bastion"
  type        = number
}

variable "private_subnet_index" {
  description = "Índice de subnet privada para el servidor privado"
  type        = number
}

variable "key_name" {
  description = "Nombre del key pair para acceso SSH"
  type        = string
}

variable "bastion_allowed_ssh_cidrs" {
  description = "Lista de CIDRs permitidos para conexión SSH al bastion"
  type        = list(string)
}

###########################################
#       VARIABLES PARA EL MODULO S3       #
###########################################

variable "enable_versioning" {
  description = "Habilitar versionado en el bucket S3"
  type        = string
}

variable "block_public_acls" {
  description = "Bloquear ACLs públicas para el bucket S3"
  type        = bool
}

variable "block_public_policy" {
  description = "Bloquear políticas públicas para el bucket S3"
  type        = bool
}

variable "ignore_public_acls" {
  description = "Ignorar ACLs públicas para el bucket S3"
  type        = bool
}

variable "restrict_public_buckets" {
  description = "Restringir el acceso público al bucket S3"
  type        = bool
}
