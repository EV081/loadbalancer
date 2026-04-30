variable "aws_region" {
  description = "Región de AWS"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nombre del proyecto"
  default     = "ms1-usuarios"
}

variable "ami_id" {
  description = "AMI para las instancias EC2"
  default     = "ami-014a5051e34d52b46"
}

variable "instance_type" {
  description = "Tipo de instancia EC2"
  default     = "t2.micro"
}

variable "instance_count" {
  description = "Número de instancias EC2"
  default     = 2
}

variable "app_port" {
  description = "Puerto del microservicio"
  default     = 8000
}

variable "key_name" {
  description = "Nombre del key pair de EC2 para SSH (opcional)"
  type        = string
  default     = null
}

variable "db_instance_type" {
  description = "Tipo de instancia EC2 para la base de datos"
  default     = "t2.micro"
}

# Variables de MySQL
variable "mysql_root_password" {
  description = "Contraseña root de MySQL"
  type        = string
  sensitive   = true
}

variable "mysql_user" {
  description = "Usuario de MySQL para la app"
  type        = string
}

variable "mysql_password" {
  description = "Contraseña de MySQL para la app"
  type        = string
  sensitive   = true
}

variable "mysql_database" {
  description = "Nombre de la base de datos"
  type        = string
}

variable "cors_allowed_origins" {
  description = "Orígenes permitidos para CORS"
  default     = "*"
}
