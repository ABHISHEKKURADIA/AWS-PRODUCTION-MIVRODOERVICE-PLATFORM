terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">=1.2"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_vpc" "customVPC" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = {
    Name = "customVPC"
  }
}

resource "aws_subnet" "publicSubnetA" {
  vpc_id                  = aws_vpc.customVPC.id
  cidr_block              = var.publicSubnetCIDR[0]
  availability_zone       = var.azs[0]
  map_public_ip_on_launch = true
  tags = {
    Name = "publicSubnetA"
  }
}

resource "aws_subnet" "privateSubnetA" {
  vpc_id                  = aws_vpc.customVPC.id
  cidr_block              = var.privateSubnetCIDR[0]
  availability_zone       = var.azs[0]
  map_public_ip_on_launch = false
  tags = {
    Name = "privateSubnetA"
  }
}


resource "aws_internet_gateway" "myIGW" {
  vpc_id = aws_vpc.customVPC.id
  tags = {
    Name = "my-IGW"
  }
}

resource "aws_route_table" "myRT" {
  vpc_id = aws_vpc.customVPC.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myIGW.id
  }
  tags = {
    Name = "myRT"
  }
}

resource "aws_route_table_association" "example" {
  subnet_id      = aws_subnet.publicSubnetA.id
  route_table_id = aws_route_table.myRT.id
}

resource "aws_route_table" "privateRT" {
  vpc_id = aws_vpc.customVPC.id
  tags = {
    Name = "PrivateRT"
  }

}

resource "aws_route_table_association" "privateAssociation" {
  subnet_id      = aws_subnet.privateSubnetA.id
  route_table_id = aws_route_table.privateRT.id
}


resource "aws_subnet" "publicSubnetB" {
  vpc_id                  = aws_vpc.customVPC.id
  cidr_block              = var.publicSubnetCIDR[1]
  availability_zone       = var.azs[1]
  map_public_ip_on_launch = true
  tags = {
    Name = "publicSubnetB"
  }
}

resource "aws_subnet" "privateSubnetB" {
  vpc_id                  = aws_vpc.customVPC.id
  cidr_block              = var.privateSubnetCIDR[1]
  availability_zone       = var.azs[1]
  map_public_ip_on_launch = false
  tags = {
    Name = "privateSubnetB"
  }
}

resource "aws_route_table_association" "publicSubnetB" {
  subnet_id      = aws_subnet.publicSubnetB.id
  route_table_id = aws_route_table.myRT.id
}

resource "aws_route_table_association" "privateSubnetB" {
  subnet_id      = aws_subnet.privateSubnetB.id
  route_table_id = aws_route_table.privateRT.id
}