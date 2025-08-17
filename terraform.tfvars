#########################################
#     VARIABLE REGION PARA LA INFRA     #
#########################################

primary_region = "us-east-1"


###########################################
#     VARIABLES PARA LOS TAG GLOBALES     #
###########################################
project = "TEMP"
owner   = "Anderson"
env     = "DEV"


#################################
#     VARIABLE PARA LA VPC     #
#################################

vpc_cidr = "10.0.0.0/16"


######################################
#     VARIABLES PARA LAS SUBNETS     #
######################################

availability_zones = ["us-east-1a", "us-east-1b"]
public_subnets     = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets    = ["10.0.101.0/24", "10.0.102.0/24"]


################################################
#     VARAIBLE PARA LA UBICACION DEL NATGW     #
################################################
## [0] >> AZ "us-east-1a"
## [1] >> AZ "us-east-1b"
nat_subnet_index = 1          ### INDICE [1] HACE REFERENCIA A LA AZ "B"


#########################################
#     VARIABLES PARA INSTANCIAS EC2     #
#########################################

public_subnet_index  = 0      ### PARA EL BASTION EN AZ "us-east-1a"
private_subnet_index = 1      ### PARA EL SRV PRIVADO EN AZ "us-east-1b"

bastion_ami           = "ami-0e58b56aa4d64231b" ### AMAZON LINUX 2 
bastion_instance_type = "t2.micro"              ### CAPA GRATUITA AWS

private_ami           = "ami-0e58b56aa4d64231b" ### AMAZON LINUX 2 
private_instance_type = "t2.micro"              ### CAPA GRATUITA AWS

key_name = "key_ec2_TEMP"     ### NOMBRE DEL KEY YA CREADO EN AWS

bastion_allowed_ssh_cidrs = ["MI_IP_ADD/MASK"] ### CAMBIAR POR LA IP PUBLICA PERSONAL PARA LA CONEXION DE SSH


################################
#     VARIABLES PARA EL S3     #
################################

enable_versioning = "Enabled" ### ACTIVAR VERSIONADO EN EL BUCKET >> o "Suspended" o "Disabled"

block_public_acls       = true ### BLOQUEAR ACLS PÚBLICAS PARA EL BUCKET
block_public_policy     = true ### BLOQUEAR POLÍTICAS PÚBLICAS PARA EL BUCKET
ignore_public_acls      = true ### IGNORAR ACLS PÚBLICAS EXISTENTES
restrict_public_buckets = true ### RESTRINGIR ACCESO PÚBLICO AL BUCKET

