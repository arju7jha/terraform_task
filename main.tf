# Create AWS VPC
resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block_vpc
  instance_tenancy = var.instance_tenancy

  tags = merge(var.common_tags, {
    Name = var.vpc_name
  })
}

# Create AWS public subnet
resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnet_cidr
  availability_zone = var.public_subnet_az

  tags = merge(var.common_tags, {
    Name = var.public_subnet_name
    Type = "Public"
  })
}

# Create AWS private subnet
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.private_subnet_az

  tags = merge(var.common_tags, {
    Name = var.private_subnet_name
    Type = "Private"
  })
}

# Create internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = merge(var.common_tags, {
    Name = var.igw_name
  })
}

# Create a public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.default_route_cidr
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = merge(var.common_tags, {
    Name = var.public_rt_name
    Type = "Public"
  })
}

# Associate public route table
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Create elastic IP address
resource "aws_eip" "lb" {
  domain = var.eip_domain

  tags = merge(var.common_tags, {
    Name = var.eip_name
  })

  depends_on = [aws_internet_gateway.gw]
}

# Create NAT gateway
resource "aws_nat_gateway" "example" {
  subnet_id     = aws_subnet.public.id
  allocation_id = aws_eip.lb.id

  tags = merge(var.common_tags, {
    Name = var.nat_gateway_name
  })

  depends_on = [aws_internet_gateway.gw]
}

# Create a private route table
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.default_route_cidr
    nat_gateway_id = aws_nat_gateway.example.id
  }

  tags = merge(var.common_tags, {
    Name = var.private_rt_name
    Type = "Private"
  })
}

# Associate private route table
resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}

# Create instance in public subnet
resource "aws_instance" "public_instance" {
  ami                         = var.ami_id
  instance_type              = var.instance_type
  key_name                   = var.key_name
  subnet_id                  = aws_subnet.public.id
  associate_public_ip_address = var.associate_public_ip

  tags = merge(var.common_tags, {
    Name = var.public_instance_name
    Type = "Public"
  })
}

# Create instance in private subnet
resource "aws_instance" "private_instance" {
  ami                         = var.ami_id
  instance_type              = var.instance_type
  key_name                   = var.key_name
  subnet_id                  = aws_subnet.private.id
  associate_public_ip_address = var.associate_private_ip

  tags = merge(var.common_tags, {
    Name = var.private_instance_name
    Type = "Private"
  })
}
