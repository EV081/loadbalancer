# ──────────────────────────────────────────────
# User data para instalar Docker + MySQL
# ──────────────────────────────────────────────
locals {
  db_user_data = <<-EOF
    #!/bin/bash
    set -e

    # Instalar Docker
    yum update -y
    yum install -y docker
    systemctl start docker
    systemctl enable docker

    # Crear volumen para persistencia de datos
    mkdir -p /data/mysql

    # Levantar contenedor de MySQL
    docker run -d \
      --name mysql \
      --restart always \
      -p 3306:3306 \
      -v /data/mysql:/var/lib/mysql \
      -e MYSQL_ROOT_PASSWORD=${var.mysql_root_password} \
      -e MYSQL_DATABASE=${var.mysql_database} \
      -e MYSQL_USER=${var.mysql_user} \
      -e MYSQL_PASSWORD=${var.mysql_password} \
      mysql:8.0
  EOF
}

# ──────────────────────────────────────────────
# Instancia EC2 para Base de Datos
# ──────────────────────────────────────────────
resource "aws_instance" "database" {
  ami                    = var.ami_id
  instance_type          = var.db_instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.database.id]
  key_name               = var.key_name
  user_data              = base64encode(local.db_user_data)

  tags = {
    Name = "Base de Datos"
  }
}

# ──────────────────────────────────────────────
# Elastic IP para la BD (IP fija)
# ──────────────────────────────────────────────
resource "aws_eip" "database" {
  instance = aws_instance.database.id
  domain   = "vpc"

  tags = {
    Name = "${var.project_name}-db-eip"
  }

  depends_on = [aws_internet_gateway.igw]
}
