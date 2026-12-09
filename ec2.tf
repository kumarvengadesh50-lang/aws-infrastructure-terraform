data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "public" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.public.id]
  key_name                    = aws_key_pair.devops.key_name
  associate_public_ip_address = true

  user_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl enable --now nginx

    echo "<h1>AWS Infrastructure Automation</h1><h2>Deployed using Terraform</h2><p>Created by Vengadesh</p>" > /var/www/html/index.html
  EOF

  metadata_options {
    http_tokens = "required"
  }

  depends_on = [aws_route_table_association.public]

  tags = {
    Name    = "DevOps-Public-EC2"
    Project = "AWS-Infrastructure-Automation"
  }
}

resource "aws_instance" "private" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private.id
  vpc_security_group_ids      = [aws_security_group.private.id]
  key_name                    = aws_key_pair.devops.key_name
  associate_public_ip_address = false

  metadata_options {
    http_tokens = "required"
  }

  depends_on = [aws_route_table_association.private]

  tags = {
    Name    = "DevOps-Private-EC2"
    Project = "AWS-Infrastructure-Automation"
  }
}
