# VPC
resource "aws_vpc" "vpc1" {
  cidr_block = var.vpc-cidr-block
  enable_dns_hostnames = true
  enable_dns_support = true
  instance_tenancy = "default"

  tags = {
    Name = "vpc-resume-app"
    env = "dev"
    Team = "DevOps"
  }
}

// Internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
    Name = "igw"
  }
}

# Public Subnet
resource "aws_subnet" "sub1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "pub-sub-1a"
  }
}

resource "aws_subnet" "sub2" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "pub-sub-1b"
  }
}

# Private Subnet
resource "aws_subnet" "sub3" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "priv-sub-1a"
  }
}

resource "aws_subnet" "sub4" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "priv-sub-1b"
  }
}

# Nat Gateway

resource "aws_nat_gateway" "nat1-gw" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.sub1.id

  tags = {
    Name = "Nat1_Gw"
  }
  
}

// Elastice ip for Nat Gateway

resource "aws_eip" "eip" {
  
}


#Public route table

# 1. Create the Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
    Name = "public-route-table"
  }
}

# 2. Add a Route (e.g., Internet access via an Internet Gateway)
resource "aws_route" "internet_access" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.gw.id
}

# 3. Associate the Route Table with a Subnet
resource "aws_route_table_association" "public_subnet_assoc" {
  subnet_id      = aws_subnet.sub1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet_assoc2" {
  subnet_id      = aws_subnet.sub2.id
  route_table_id = aws_route_table.public_rt.id
}


# Route and association for private subnets

# 1. Create the Route Table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
    Name = "private-route-table"
  }
}

# 2. Add a Route private Gateway
resource "aws_route" "private_network_access" {
  route_table_id         = aws_route_table.private_rt.id    
  destination_cidr_block = "0.0.0.0/0"                        #  <---- CIDR block ???????
  gateway_id             = aws_nat_gateway.nat1-gw.id
}

# 3. Associate the Route Table with a Subnet
resource "aws_route_table_association" "private_subnet_assoc" {
  subnet_id      = aws_subnet.sub3.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_subnet_assoc2" {
  subnet_id      = aws_subnet.sub4.id
  route_table_id = aws_route_table.private_rt.id
}


# Create s sub domain in route 53

resource "aws_route53_record" "www" {
  zone_id = data.aws_route53_zone.selected.id
  name    = "terraform.dkcaconsulting.club"
  type    = "A"
  ttl     = 300
  records = ["200.10.19.34"] // fake ip address
}
