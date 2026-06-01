# terraform-aws

This folder contains a simple Terraform configuration that provisions basic AWS infrastructure:

- VPC
- Subnet
- Security Group
- EC2 instance

## Prerequisites

- Terraform installed
- AWS credentials configured (e.g., via `aws configure` or environment variables)
- Access to the target AWS region

## Inputs

The configuration uses the following variables (see `variables.tf`):

- `aws_region` (default: `ap-south-1`)
- `instance_type` (default: `t2.micro`)
- `project_name` (default: `terraform-demo`)

## How to deploy

From this directory (`d:/Tools/terraform-aws`):

```bash
terraform init
terraform plan
terraform apply
```

To override variables:

```bash
terraform apply \
  -var="aws_region=ap-south-1" \
  -var="instance_type=t2.micro" \
  -var="project_name=terraform-demo"
```

## Outputs

After `apply`, Terraform prints:

- `vpc_id`
- `ec2_instance_id` *(note: currently this output returns the subnet id due to a mismatch in `outputs.tf`)*
- `public_ip`

## Cleanup

```bash
terraform destroy
```

## Notes

This is a minimal example. For production usage, consider:

- restricting SSH access (port 22) to your IP instead of `0.0.0.0/0`
- using a proper AMI variable instead of a hard-coded AMI id

