resource "aws_key_pair" "devops" {
  key_name   = "DevOps-Terraform-Key"
  public_key = file(pathexpand("~/.ssh/devops-terraform-key.pub"))

  tags = {
    Name    = "DevOps-Terraform-Key"
    Project = "AWS-Infrastructure-Automation"
  }
}
