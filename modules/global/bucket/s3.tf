##############################
#     RECURSO: BUCKET S3     #
##############################

resource "aws_s3_bucket" "bucket" {
  bucket = "${var.project}-bucket"            
}


#######################################
#     CONFIGURACION DE VERSIONADO     #
#######################################

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = var.enable_versioning            ### VERSIONADO STATUS
  }
}


###############################################
#     BLOQUEO DE ACCESO PÚBLICO AL BUCKET     #
###############################################

resource "aws_s3_bucket_public_access_block" "bucket_block" {
  bucket                  = aws_s3_bucket.bucket.id

  block_public_acls       = var.block_public_acls              ### BLOQUEAR ACLS PÚBLICAS
  block_public_policy     = var.block_public_policy            ### BLOQUEAR POLÍTICAS PÚBLICAS
  ignore_public_acls      = var.ignore_public_acls             ### IGNORAR ACLS PÚBLICAS EXISTENTES
  restrict_public_buckets = var.restrict_public_buckets        ### RESTRINGIR ACCESO PÚBLICO AL S3
}


####################################################
#     POLITICA DE ACCESO DEL ROL EC2 AL BUCKET     #
####################################################

resource "aws_s3_bucket_policy" "ec2_access" {
  bucket = aws_s3_bucket.bucket.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Sid       = "AllowEC2RoleAccess"        
      Effect    = "Allow"                     ### PERMITE ACCESO
      Principal = {
        AWS = var.ec2_role_arn                ### SOLO EL ROL IAM DE EC2 PUEDE ACCEDER
      }
      Action = [
        "s3:GetObject",                       ### PERMISO DE LECTURA DE OBJETOS
        "s3:PutObject",                       ### PERMISO DE ESCRITURA DE OBJETOS
        "s3:ListBucket"                       ### PERMISO DE LISTADO DEL BUCKET
      ]
      Resource = [
        aws_s3_bucket.bucket.arn,             ### ACCESO AL BUCKET CREADO
        "${aws_s3_bucket.bucket.arn}/*"       ### ACCESO A TODOS LOS OBJETOS DEL BUCKET
      ]
    }]
  })
}
