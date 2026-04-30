# ──────────────────────────────────────────────
# SG para el ALB (solo tráfico interno del VPC)
# ──────────────────────────────────────────────
resource "aws_security_group" "alb" {
  name_prefix = "${var.project_name}-alb-"
  description = "Security group para ALB privado"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTP desde VPC"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [aws_vpc.main.cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-alb-sg"
  }
}

# ──────────────────────────────────────────────
# SG para las instancias EC2
# ──────────────────────────────────────────────
resource "aws_security_group" "ec2" {
  name_prefix = "${var.project_name}-ec2-"
  description = "Security group para instancias EC2"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "App port desde ALB"
    from_port       = var.app_port
    to_port         = var.app_port
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-ec2-sg"
  }
}

# ──────────────────────────────────────────────
# SG para la instancia de Base de Datos
# ──────────────────────────────────────────────
resource "aws_security_group" "database" {
  name_prefix = "${var.project_name}-db-"
  description = "Security group para instancia de Base de Datos"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "MySQL desde instancias de app"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-db-sg"
  }
}
