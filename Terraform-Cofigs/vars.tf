##############################
# General Settings
##############################

variable "region" {
  description = "AWS Region"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the project"
  default     = "3tier-app"
}


##############################
# VPC & Subnet CIDRs
##############################

variable "vpc_cidr" {
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}

# Public Subnets
variable "public_subnet1_cidr" {
  description = "Public Subnet 1"
  default     = "10.0.1.0/24"
}

variable "public_subnet2_cidr" {
  description = "Public Subnet 2"
  default     = "10.0.2.0/24"
}

# Private App Subnets
variable "private_app_subnet1_cidr" {
  description = "Private App Subnet 1"
  default     = "10.0.3.0/24"
}

variable "private_app_subnet2_cidr" {
  description = "Private App Subnet 2"
  default     = "10.0.4.0/24"
}

# Private DB Subnets
variable "private_db_subnet1_cidr" {
  description = "Private DB Subnet 1"
  default     = "10.0.5.0/24"
}

variable "private_db_subnet2_cidr" {
  description = "Private DB Subnet 2"
  default     = "10.0.6.0/24"
}


##############################
# EC2 Instance Variables
##############################

variable "instance_type" {
  description = "Instance type for EC2"
  default     = "t3.micro"
}

variable "key_name" {
  description = "SSH key pair name"
  default     = "Bhupal"
}


##############################
# Tags
##############################

variable "common_tags" {
  type = map(string)
  default = {
    Owner       = "Bhupal"
    Environment = "Dev"
    Project     = "3tier-app"
  }
}
