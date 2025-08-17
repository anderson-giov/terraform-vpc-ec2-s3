
########################
#     RECURSO: VPC     #
########################

variable "vpc_cidr" {
  description = "CIDR block para la VPC"
  type        = string
}


############################
#     RECURSO: SUBNETS     #
############################

variable "availability_zones" {
  description = "AZs donde se crearán las subredes"
  type        = list(string)
}

variable "public_subnets" {
  description = "Lista de CIDR blocks para subredes públicas"
  type        = list(string)
}

variable "private_subnets" {
  description = "Lista de CIDR blocks para subredes privadas"
  type        = list(string)
}


###############################
#     UBICACION DEL NATGW     #
###############################

variable "nat_subnet_index" {
  description = "Índice de la subred PUBLICA donde se ubicará el NAT Gateway"
  type    = number
}

