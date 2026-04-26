#------------ auth -----------#
aws_region  = "us-east-1"
aws_profile = "sakib"

#----------- Common --------------------#
project_name = "Sakibs-Paradise"
environment  = "dev"
common_tags = {
  ManagedBy = "Terraform"
  Owner     = "Sakib"
}

#---------- VPC ------------#
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]

#---------- Security Group ------------#
ssh_allowed_cidrs = ["0.0.0.0/0"]

#---------- EC2 ------------#
instance_type = "t2.micro"
key_name      = "module-7-key"
ami_id        = "ami-0c02fb55956c7d316"
