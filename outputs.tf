output "vpc_id" {
   description = "ID of the created VPC"
   value = module.vpc.vpc_id 
}

output "public_subnet_ids" {
   description = "ID of the created Public Subnet"
   value = module.vpc.public_subnet_ids 
}

output "private_subnet_ids" {
   description = "ID of the created Public Subnet"
   value = module.vpc.private_subnet_ids 
}

#------Security Group ------#

output "public_sg_id" {
  description = "Security group ID for the frontend server"
  value = module.sg.public_sg_id
}

output "private_sg_id" {
  description = "Security group ID for the frontend server"
  value = module.sg.private_sg_id
}

#------aws instance ---------#

output "public_ec2_id" {
  description = "Security group ID for the frontend server"
  value = module.ec2.public_ec2_id
}

output "bastion_ec2_id" {
  description = "Security group ID for the frontend server"
  value = module.ec2.bastion_ec2_id
}

output "private_ec2_id" {
  description = "Security group ID for the frontend server"
  value = module.ec2.private_ec2_id
}

output "public_ec2_ip" {
  description = "Security group ID for the frontend server"
  value = module.ec2.public_ec2_ip
}

output "bastion_ec2_ip" {
  description = "Security group ID for the frontend server"
  value = module.ec2.bastion_ec2_ip
}

output "private_ec2_ip" {
  description = "Security group ID for the frontend server"
  value = module.ec2.private_ec2_ip
}