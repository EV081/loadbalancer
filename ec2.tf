# ──────────────────────────────────────────────
# User data script para instalar el microservicio
# ──────────────────────────────────────────────
locals {
  user_data = <<-EOF
    #!/bin/bash
    set -e

    # Instalar dependencias
    yum update -y
    yum install -y git python3 python3-pip

    # Clonar el microservicio
    cd /opt
    git clone https://github.com/PauloMiraBarr/ms1-usuarios.git
    cd ms1-usuarios

    # Crear archivo .env
    # MYSQL_HOST apunta a la IP privada de la instancia "Base de Datos"
    cat > .env <<ENVEOF
    FASTAPI_PORT=${var.app_port}
    MYSQL_HOST=${aws_instance.database.private_ip}
    MYSQL_PORT=3306
    MYSQL_USER=${var.mysql_user}
    MYSQL_PASSWORD=${var.mysql_password}
    MYSQL_DATABASE=${var.mysql_database}
    CORS_ALLOWED_ORIGINS=${var.cors_allowed_origins}
    ENVEOF

    # Instalar dependencias de Python
    pip3 install -r requirements.txt

    # Crear servicio systemd
    cat > /etc/systemd/system/ms1-usuarios.service <<SVCEOF
    [Unit]
    Description=MS1 Usuarios FastAPI
    After=network.target

    [Service]
    Type=simple
    WorkingDirectory=/opt/ms1-usuarios
    EnvironmentFile=/opt/ms1-usuarios/.env
    ExecStart=/usr/local/bin/uvicorn main:app --host 0.0.0.0 --port ${var.app_port}
    Restart=always
    RestartSec=5

    [Install]
    WantedBy=multi-user.target
    SVCEOF

    systemctl daemon-reload
    systemctl enable ms1-usuarios
    systemctl start ms1-usuarios
  EOF
}

# ──────────────────────────────────────────────
# Instancias EC2
# ──────────────────────────────────────────────
resource "aws_instance" "app" {
  count                  = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private[count.index].id
  vpc_security_group_ids = [aws_security_group.ec2.id]
  key_name               = var.key_name
  user_data              = base64encode(local.user_data)

  tags = {
    Name = "${var.project_name}-instance-${count.index + 1}"
  }
}
