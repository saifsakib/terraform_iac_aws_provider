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

#---------- VPC Related Variables ------------#

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets (frontend lives in [0])"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets (backend and database live in [0])"
  type        = list(string)
}

variable "availability_zones" {
  description = "AZs to spread subnets across — must match length of subnet CIDR lists"
  type        = list(string)
}
