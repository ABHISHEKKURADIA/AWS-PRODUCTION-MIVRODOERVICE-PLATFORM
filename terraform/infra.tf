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
  region = "ap-south-1"
}

resource "aws_vpc" "customVPC" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "customVPC"
  }
}

resource "aws_subnet" "publicSubnet" {
  vpc_id                  = aws_vpc.customVPC.id
  cidr_block              = "10.0.0.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "publicSubnet"
  }
}

resource "aws_subnet" "privateSubnet" {
  vpc_id                  = aws_vpc.customVPC.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = false
  tags = {
    Name = "privateSubnet"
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
  subnet_id      = aws_subnet.publicSubnet.id
  route_table_id = aws_route_table.myRT.id
}

resource "aws_route_table" "privateRT" {
  vpc_id = aws_vpc.customVPC.id
  tags = {
    Name = "PrivateRT"
  }

}

resource "aws_route_table_association" "privateAssociation" {
  subnet_id      = aws_subnet.privateSubnet.id
  route_table_id = aws_route_table.privateRT.id
}


resource "aws_subnet" "publicSubnetA" {
  vpc_id = aws_vpc.customVPC.id
  cidr_block = "10.0.3.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true
  tags = {
    Name="publicSubnetA"
  }
}

resource "aws_subnet" "privateSubnetA" {
  vpc_id = aws_vpc.customVPC.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "ap-south-1a"
  map_public_ip_on_launch = false
  tags = {
    Name="privateSubnetA"
  }
}

resource "aws_route_table_association" "publicSubnetA" {
  subnet_id = aws_subnet.publicSubnetA.id
  route_table_id = aws_route_table.myRT.id
}

resource "aws_route_table_association" "privateSubnetA" {
  subnet_id = aws_subnet.privateSubnetA.id
  route_table_id = aws_route_table.privateRT.id
}