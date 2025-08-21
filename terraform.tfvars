# VPC Configuration
cidr_block_vpc    = "10.0.0.0/16"
instance_tenancy  = "default"
vpc_name         = "arju-vpc"

# Public Subnet Configuration
public_subnet_cidr = "10.0.1.0/24"
public_subnet_az   = "us-east-2a"
public_subnet_name = "arju-public-subnet"

# Private Subnet Configuration
private_subnet_cidr = "10.0.2.0/24"
private_subnet_az   = "us-east-2b"
private_subnet_name = "arju-private-subnet"

# Gateway and Route Table Names
igw_name         = "arju-IGW"
public_rt_name   = "arju-pub-RT"
private_rt_name  = "arju-pvt-RT"

# Network Configuration
default_route_cidr = "0.0.0.0/0"
eip_domain        = "vpc"
eip_name          = "arju-EIP"
nat_gateway_name  = "arju-NAT-GW"

# EC2 Instance Configuration
ami_id                = "ami-0b05d988257befbbe"  # Update with your region's AMI
instance_type         = "t2.small"
key_name             = "ar-server-key"
public_instance_name  = "arju-server-1"
private_instance_name = "arju-server-2"
associate_public_ip   = true
associate_private_ip  = false

# Regional Configuration
aws_region = "us-east-2"

# Common Tags
common_tags = {
  Environment = "dev"
  Project     = "arju-infrastructure"
  Owner       = "arju"
  ManagedBy   = "terraform"
}
