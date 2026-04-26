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


#------Security Group ---------#

variable "ssh_allowed_cidrs" {
  description = "CIDR list allowed to SSH into the server on port 22"
  type        = list(string)
}