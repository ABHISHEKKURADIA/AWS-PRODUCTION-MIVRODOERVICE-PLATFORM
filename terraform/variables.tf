variable "aws_region" {
  description = "AWS region where infrastructure will be deployed"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR Block for custom VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability Zones in ap-south-1"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "publicSubnetCIDR" {
  description = "CIDR for public Subnet"
  type        = list(string)
  default     = ["10.0.0.0/24", "10.0.3.0/24"]
}

variable "privateSubnetCIDR" {
  description = "CIDR for private Subnet"
  type        = list(string)
  default     = ["10.0.2.0/24", "10.0.1.0/24"]
}