
# For the purpose of this project, I did not include the values 
variable "ami_id" {
  description = "EC2 AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2's size"
  type        = string
}

variable "region" {
  description = "Region within which EC2 should be deployed"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR"
  type        = string
}

variable "gateway_cidr" {
  description = "Gateway CIDR"
  type        = string
}