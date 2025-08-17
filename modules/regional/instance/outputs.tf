
###
### INSTANCIA: BASTION PUBLICO
###

output "bastion_public_ip" {
  description = "IP pública de la instancia bastion"
  value       = aws_instance.bastion.public_ip
}

output "bastion_instance_id" {
  description = "ID de la instancia bastion"
  value       = aws_instance.bastion.id
}


###
### INSTANCIA: SERVIDOR PRIVADO
###

output "private_instance_id" {
  description = "ID de la instancia privada"
  value       = aws_instance.private_server.id
}

output "private_instance_private_ip" {
  description = "IP privada de la instancia privada"
  value       = aws_instance.private_server.private_ip
}


###
### VALOR NECESARIO PARA EL S3
###

output "ec2_role_arn" {
  value = aws_iam_role.ec2_role.arn
}


