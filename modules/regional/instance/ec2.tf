##################################
#     SECURITY GROUP BASTION     #
##################################

resource "aws_security_group" "bastion_sg" {
  name        = "${var.project}-bastion-sg"
  description = "Permite solo SSH desde IPs autorizadas al bastion host"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.bastion_allowed_ssh_cidrs
    description = "Permite SSH desde IPs autorizadas"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Permite todo el trafico de salida"
  }
}


###########################################
#     SECURITY GROUP SERVIDOR PRIVADO     #
###########################################

resource "aws_security_group" "private_sg" {
  name        = "${var.project}-private-sg"
  description = "Permite trafico SSH, HTTP, HTTPS solo desde bastion"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion_sg.id]
    description     = "Permite SSH solo desde bastion host"
  }

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion_sg.id]
    description     = "Permite HTTP solo desde bastion host"
  }

  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion_sg.id]
    description     = "Permite HTTPS solo desde bastion host"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Permite todo el trafico de salida"
  }
}


#############################
#     ROLE IAM PARA EC2     #
#############################

resource "aws_iam_role" "ec2_role" {
  name = "${var.project}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"                 ### ASUMIR UN ROL IAM Y OBTENER CREDENCIALES TEMPORALES
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}


###
### VINCULAR CADA POLICY CON EL ROL ANTERIOR
###

resource "aws_iam_policy_attachment" "ssm_attach" {
  name       = "${var.project}-ssm-attach"
  roles      = [aws_iam_role.ec2_role.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"           ### PERMITE GESTIÓN REMOTA MEDIANTE SSM
}

resource "aws_iam_policy_attachment" "s3_attach" {
  name       = "${var.project}-s3-attach"
  roles      = [aws_iam_role.ec2_role.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"                     ### PERMISOS COMPELTOS DE LECTURA Y ESCRITURA
}

resource "aws_iam_policy_attachment" "cw_attach" {
  name       = "${var.project}-cw-attach"
  roles      = [aws_iam_role.ec2_role.name]
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"            ### PERMITE ENVÍO DE MÉTRICAS Y LOGS A CLOUDWATCH
}


###
### ASOCIAR EL ROL CON EL PERFIL PARA QUE LO USEN LAS INSTANCIAS EC2
###

resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = "${var.project}-instance-profile"
  role = aws_iam_role.ec2_role.name
}


######################################
#     INSTANCIA: BASTION PUBLICO     #
######################################

resource "aws_instance" "bastion" {
  ami                         = var.bastion_ami
  instance_type               = var.bastion_instance_type
  subnet_id                   = var.public_subnet_ids[var.public_subnet_index]              ### UBICACION DEL EC2 EN QUÉ SUBNET PONER, LEER variableS.tf
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.bastion_sg.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.ec2_instance_profile.name
}

#######################################
#     INSTANCIA: SERVIDOR PRIVADO     #
#######################################

resource "aws_instance" "private_server" {
  ami                         = var.private_ami
  instance_type               = var.private_instance_type
  subnet_id                   = var.private_subnet_ids[var.private_subnet_index]             ### UBICACION DEL EC2 EN QUÉ SUBNET PONER, LEER variableS.tf
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.private_sg.id]
  associate_public_ip_address = false
  iam_instance_profile        = aws_iam_instance_profile.ec2_instance_profile.name
}
