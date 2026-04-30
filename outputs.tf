output "api_gateway_url" {
  description = "URL base del API Gateway"
  value       = aws_api_gateway_stage.main.invoke_url
}

output "api_gateway_endpoints" {
  description = "Endpoints disponibles"
  value = {
    swagger     = "${aws_api_gateway_stage.main.invoke_url}/docs"
    health      = "${aws_api_gateway_stage.main.invoke_url}/health"
    login       = "${aws_api_gateway_stage.main.invoke_url}/login"
    usuarios    = "${aws_api_gateway_stage.main.invoke_url}/usuarios"
    all         = "${aws_api_gateway_stage.main.invoke_url}/all"
    direcciones = "${aws_api_gateway_stage.main.invoke_url}/direcciones"
  }
}

output "alb_dns_name" {
  description = "DNS del ALB privado (solo accesible dentro del VPC)"
  value       = aws_lb.private.dns_name
}

output "vpc_id" {
  description = "ID del VPC"
  value       = aws_vpc.main.id
}

output "private_subnet_ids" {
  description = "IDs de las subnets privadas"
  value       = aws_subnet.private[*].id
}

output "ec2_instance_ids" {
  description = "IDs de las instancias EC2"
  value       = aws_instance.app[*].id
}

output "database_elastic_ip" {
  description = "IP pública (Elastic IP) de la instancia Base de Datos"
  value       = aws_eip.database.public_ip
}

output "database_private_ip" {
  description = "IP privada de la BD (usada por los microservicios)"
  value       = aws_instance.database.private_ip
}

output "database_instance_id" {
  description = "ID de la instancia de Base de Datos"
  value       = aws_instance.database.id
}
