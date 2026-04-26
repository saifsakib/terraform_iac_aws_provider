#----------- Common --------------------#

variable "project_name" {
  description = "Short project identifier used in all resource names and tags"
  type        = string
}

variable "environment" {
  description = "Deployment environment (production, staging, dev)"
  type        = string
}

variable "common_tags" {
  description = "Additional tags applied to every resource"
  type        = map(string)
  default     = {}
}

#------------- VPC ------------#

variable "vpc_id" {
    description = "Id of the created vpc"
    type = string
}

variable "public_subnet_id" {
    description = "id of public subnet Id"
    type = string
}

variable "private_subnet_id" {
    description = "id of Private subnet Id"
    type = string
}

#-----------Security Group----------#

variable "public_security_group_id" {
    description = "id of Public SG Id"
    type = string
}

variable "private_security_group_id" {
    description = "id of Private SG Id"
    type = string
}


#------- EC2 Instance ---------#
variable "instance_type" {
  description = "Instance Type Of EC2 Instances"
  type        = string
}

variable "key_name" {
    description = "key name"
    type = string
}

variable "ami_id" {
    description = "ami id"
    type = string
}