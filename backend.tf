
terraform {
  backend "s3" {
    bucket  = "history-terraform"         ### NOMBRE DEL BUCKET S3
    key     = "tfstate/terraform.tfstate" ### RUTA DENTRO DEL BUCKET
    region  = "us-east-1"                 ### REGIÓN DEL BUCKET
    encrypt = true                        ### ENCRIPTAR EL ARCHIVO TFSTATE

    ## dynamodb_table = "terraform-lock-table"         ### TABLA DYNAMODB PARA LOCKING

  }
}
