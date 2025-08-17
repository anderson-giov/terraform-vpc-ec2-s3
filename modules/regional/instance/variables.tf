
######################################
#     PARTE DEL NOMBRE REQUERIDO     #
######################################

variable "project" {
  description = "Nombre del proyecto"
  type        = string
}


###################################################
#     UBICACION DEL EC2 BASTION Y SRV PRIVADO     #
###################################################

variable "public_subnet_ids" {
  type        = list(string)
  description = "Lista de IDs de subnets públicas"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Lista de IDs de subnets privadas"
}

variable "public_subnet_index" {
  description = "Índice de la subred pública donde se ubicará el bastion público"
  type        = number
}

variable "private_subnet_index" {
  description = "Índice de la subred privada donde se ubicará el servidor privado"
  type        = number
}


################################
#     RECURSO: EC2 BASTION     #
################################

variable "bastion_ami" {
  description = "AMI ID para el bastion público"
  type        = string
}

variable "bastion_instance_type" {
  description = "Tipo de instancia para el bastion público"
  type        = string
}


################################
#     RECURSO: EC2 PRIVADO     #
################################

variable "private_ami" {
  description = "AMI ID para la instancia privada"
  type        = string
}

variable "private_instance_type" {
  description = "Tipo de instancia para la instancia privada"
  type        = string
}


###
### KEY_NAME DE AMBAS EC2 
###

variable "key_name" {
  description = "Nombre del key para acceso SSH a las EC2"
  type        = string
}


###
### LISTA DE IPs PERMITIDAS PARA EL ACCESO POR SSH
###

variable "bastion_allowed_ssh_cidrs" {
  description = "Lista de CIDRs permitidos para conexión SSH al bastion"
  type        = list(string)
}


###
### LLAMAR AL VALOR DEL NETWORK/OUTPUTS
###

variable "vpc_id" {
  type = string
  description = "ID de la VPC"
}
