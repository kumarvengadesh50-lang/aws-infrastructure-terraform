resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "DevOps-IGW"
    Project = "AWS-Infrastructure-Automation"
  }
}

resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name    = "DevOps-NAT-EIP"
    Project = "AWS-Infrastructure-Automation"
  }
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public.id

  depends_on = [aws_internet_gateway.main]

  tags = {
    Name    = "DevOps-NAT-Gateway"
    Project = "AWS-Infrastructure-Automation"
  }
}
