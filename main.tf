


module "vpc" {
  source = "./modules/vpc"
  project_name = var.project_name
  environment  = var.environment  
  vpc_cidr = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones = var.availability_zones    
}

module "sg" {
  source = "./modules/sg"
  project_name = var.project_name
  environment  = var.environment
  vpc_id = module.vpc.vpc_id
  ssh_allowed_cidrs = var.ssh_allowed_cidrs
}

module "ec2" {
  source = "./modules/ec2"
  project_name = var.project_name
  environment  = var.environment
  vpc_id = module.vpc.vpc_id
  key_name = var.key_name
  ami_id = var.ami_id
  instance_type = var.instance_type
  public_subnet_id = module.vpc.public_subnet_ids[0]
  private_subnet_id = module.vpc.private_subnet_ids[0]
  public_security_group_id = module.sg.public_sg_id
  private_security_group_id = module.sg.private_sg_id
}