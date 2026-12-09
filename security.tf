resource "aws_security_group" "public" {
  name        = "DevOps-Public-SG"
  description = "Public EC2 Security Group"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH from Terraform Server"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "DevOps-Public-SG"
  }
}

resource "aws_security_group" "private" {
  name        = "DevOps-Private-SG"
  description = "Private EC2 Security Group"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "SSH from Public EC2"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.public.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "DevOps-Private-SG"
  }
}
