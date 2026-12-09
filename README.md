# AWS Infrastructure Automation using Terraform

## Project Overview

This project demonstrates automated AWS infrastructure provisioning using Terraform and Infrastructure as Code (IaC).

The infrastructure includes a custom VPC, public and private subnets, Internet Gateway, NAT Gateway, security groups, and EC2 instances with automated Nginx deployment.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- AWS CLI
- Ubuntu Linux
- Nginx
- Git and GitHub
- SSH

## Architecture

```text
Terraform Control Server
        |
        | AWS API / IAM Role
        v
AWS VPC (10.0.0.0/16)
        |
        +-- Public Subnet (10.0.1.0/24)
        |     +-- Public EC2 (Nginx / Bastion)
        |     +-- NAT Gateway + Elastic IP
        |     +-- Default Route to Internet Gateway
        |
        +-- Private Subnet (10.0.2.0/24)
              +-- Private EC2
              +-- Default Route to NAT Gateway
```

## AWS Resources Provisioned

| Resource | Quantity |
|---|---:|
| VPC | 1 |
| Subnets | 2 |
| Internet Gateway | 1 |
| NAT Gateway | 1 |
| Elastic IP | 1 |
| Route Tables | 2 |
| Route Table Associations | 2 |
| Security Groups | 2 |
| EC2 Instances | 2 |
| SSH Key Pair | 1 |
| **Total Terraform-managed resources** | **15** |

## Key Features

- Automated infrastructure provisioning using Terraform.
- Public and private subnet isolation.
- IAM role-based AWS authentication.
- Restricted SSH access using security groups.
- Private EC2 access through a bastion host using SSH ProxyJump.
- Outbound internet connectivity through a NAT Gateway.
- Automated Nginx installation using EC2 User Data.
- Dynamic Ubuntu AMI selection.
- IMDSv2 enforcement.
- Sensitive Terraform files excluded using .gitignore.

## Project Structure

```text
aws-infrastructure-terraform/
├── provider.tf
├── vpc.tf
├── subnets.tf
├── gateway.tf
├── routes.tf
├── security.tf
├── keypair.tf
├── ec2.tf
├── variables.tf
├── outputs.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Deployment Instructions

### Prerequisites

- AWS account with appropriate IAM permissions
- Terraform installed
- AWS CLI configured with authorized credentials or an IAM role
- SSH client

Generate an SSH key pair:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/devops-terraform-key
```

Create a local `terraform.tfvars` file:

```hcl
admin_cidr = "YOUR_TRUSTED_PUBLIC_IP/32"
```

Replace the placeholder with your actual trusted public IPv4 address.

Initialize and deploy:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

View deployment outputs:

```bash
terraform output
```

## Testing and Validation

The following tests were successfully completed during the lab:

- Public EC2 SSH connectivity.
- Automatic Nginx installation.
- Public website accessibility.
- Private EC2 connectivity using SSH ProxyJump.
- Private EC2 outbound internet connectivity.
- NAT Gateway public IP verification.

## Challenges and Troubleshooting

During deployment, AWS returned an AddressLimitExceeded error while allocating an Elastic IP.

The issue was resolved by releasing an unnecessary Elastic IP and continuing Terraform deployment. Previously provisioned resources were retained through Terraform state management.

## Resource Cleanup

To avoid unnecessary AWS charges, destroy the project resources after testing:

```bash
terraform plan -destroy
terraform destroy
```

## Limitations and Future Improvements

This is a standalone, single-Availability-Zone learning project.

Future improvements could include:

- Multi-AZ architecture.
- Terraform modules.
- Remote state management.
- Least-privilege IAM policies.
- Application Load Balancer.
- HTTPS configuration.
- CloudWatch monitoring.

## Author

**Vengadesh**

Aspiring AWS DevOps Engineer

Hands-on project focused on AWS networking, Infrastructure as Code, Linux administration, infrastructure automation, and cloud troubleshooting.
