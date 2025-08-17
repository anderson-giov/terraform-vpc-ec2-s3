
#########################################
#     OUTPUTS DEL MÓDULO NETWORKING     #
#########################################

output "vpc_id" {
  description = "ID de la VPC creada"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Lista de IDs de las subnets públicas"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Lista de IDs de las subnets privadas"
  value       = module.networking.private_subnet_ids
}


##################################
#     OUTPUTS DEL MÓDULO EC2     #
##################################

output "bastion_public_ip" {
  description = "IP pública de la instancia bastion"
  value       = module.ec2.bastion_public_ip
}

output "private_instance_private_ip" {
  description = "IP privada de la instancia privada"
  value       = module.ec2.private_instance_private_ip
}


#################################
#     OUTPUTS DEL MÓDULO S3     #
#################################

output "s3_bucket_name" {
  description = "Nombre del bucket S3"
  value       = module.s3.bucket_name
}
