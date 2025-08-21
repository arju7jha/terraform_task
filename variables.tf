# VPC Variables
variable "cidr_block_vpc" {
  description = "CIDR block for VPC"
}

variable "instance_tenancy" {
  description = "VPC instance tenancy"
}

variable "vpc_name" {
  description = "Name tag for VPC"
}

# Public Subnet Variables
variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
}

variable "public_subnet_az" {
  description = "Availability zone for public subnet"
}

variable "public_subnet_name" {
  description = "Name tag for public subnet"
}

# Private Subnet Variables
variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
}

variable "private_subnet_az" {
  description = "Availability zone for private subnet"
}

variable "private_subnet_name" {
  description = "Name tag for private subnet"
}

# Internet Gateway Variables
variable "igw_name" {
  description = "Name tag for Internet Gateway"
}

# Route Table Variables
variable "public_rt_name" {
  description = "Name tag for public route table"
}

variable "private_rt_name" {
  description = "Name tag for private route table"
}

variable "default_route_cidr" {
  description = "Default route CIDR block"
}

# Elastic IP Variables
variable "eip_domain" {
  description = "Domain for Elastic IP"
}

variable "eip_name" {
  description = "Name tag for Elastic IP"
}

# NAT Gateway Variables
variable "nat_gateway_name" {
  description = "Name tag for NAT Gateway"
}

# EC2 Instance Variables
variable "ami_id" {
  description = "AMI ID for EC2 instances"
}

variable "instance_type" {
  description = "Instance type for EC2 instances"
}

variable "key_name" {
  description = "Key pair name for EC2 instances"
}

variable "public_instance_name" {
  description = "Name tag for public EC2 instance"
}

variable "private_instance_name" {
  description = "Name tag for private EC2 instance"
}

variable "associate_public_ip" {
  description = "Whether to associate public IP with public instance"
}

variable "associate_private_ip" {
  description = "Whether to associate public IP with private instance"
}

# Common Tags
variable "common_tags" {
  description = "Common tags to apply to all resources"
}

# Region Variable
variable "aws_region" {
  description = "AWS region for resources"
}
