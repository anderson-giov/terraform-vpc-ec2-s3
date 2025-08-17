
########################
#     RECURSO: VPC     #
########################

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true         ### PARA LA CONEXION VIA SSM

}


#####################################
#     RECURSO: INTERNET GATEWAY     #
#####################################

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  
}


######################################
#     CREACION DE SUBNET PUBLICA     #
######################################

resource "aws_subnet" "public" {
  count             = length(var.public_subnets)                ### DEPENDE DE CUANTOS CIDRs SE DECLARE EN variableS.tf
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnets[count.index]
  availability_zone = var.availability_zones[count.index]
  map_public_ip_on_launch = true                                ### ESPECIFICAMOS QUE LA SUBNET ES PUBLICA.
  
}


######################################
#     CREACION DE SUBNET PRIVADA     #
######################################

resource "aws_subnet" "private" {
  count             = length(var.private_subnets)               ### DEPENDE DE CUANTOS CIDRs SE DECLARE EN variableS.tf
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnets[count.index]
  availability_zone = var.availability_zones[count.index]
  map_public_ip_on_launch = false                               ### OPCIONAL, POR DEFAULT (FALSE) ES PRIVADA.
  
}



##############################################
#     RECURSO: IP ELASTICA PARA EL NATGW     #
##############################################

resource "aws_eip" "nat" {
  domain = "vpc"
}


################################
#     RECURSO: NAT GATEWAY     #
################################

resource "aws_nat_gateway" "natgw" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public[var.nat_subnet_index].id            ### UBICACION DEL NATGW EN QUÉ AZ PONER, LEER variableS.tf 

  depends_on = [aws_internet_gateway.igw]

}


####################################################
#     DECLARANDO TABLA DE ENRUTAMIENTO PUBLICO     #
####################################################

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id                    ### DIRIGIR EL TRAFICO A CUALQUIER DESTINO POR EL INTERNET GW
  }

}

resource "aws_route_table_association" "public" {
  count          = length(var.public_subnets)                   ### DEPENDE DE CUANTAS SUBNET PUBLICA SE DECLARE EN variableS.tf 
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}


####################################################
#     DECLARANDO TABLA DE ENRUTAMIENTO PRIVADO     #
####################################################

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgw.id                   ### DIRIGIR EL TRAFICO A CUALQUIER DESTINO POR EL NAT GW
  }

}

resource "aws_route_table_association" "private" {
  count          = length(var.private_subnets)                  ### DEPENDE DE CUANTAS SUBNET PRIVADA SE DECLARE EN variableS.tf
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}


