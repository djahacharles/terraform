resource "aws_vpc" "my-vpc" {
  cidr_block = var.vpc-cidr-block
  instance_tenancy = var.vpc-tenancy

  tags = {
    Name = var.vpc-name
  }
}

resource "aws_internet_gateway" "inter-gw" {
  vpc_id = aws_vpc.my-vpc.id
}
