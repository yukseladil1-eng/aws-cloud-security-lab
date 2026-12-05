
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}
locals {
  project_name = "cloud-security-lab"

  vpc_name = "cloud-security-lab-vpc"
  vpc_cidr = "10.20.0.0/16"

  subnets = {
    private = {
      name = "cloud-security-private-subnet"
      cidr = "10.20.1.0/24"
    }

    app = {
      name = "cloud-security-app-subnet"
      cidr = "10.20.2.0/24"
    }
  }
}

output "lab_network_plan" {
  value = {
    vpc_name = local.vpc_name
    vpc_cidr = local.vpc_cidr
    subnets  = local.subnets
  }
}

resource "aws_vpc" "lab" {
  cidr_block = local.vpc_cidr

  tags = {
    Name = local.vpc_name
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.lab.id

  tags = {
    Name = "cloud-security-private-rt"
  }
}

resource "aws_route_table_association" "private" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}


resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = local.subnets.private.cidr
  availability_zone       = "eu-north-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = local.subnets.private.name
  }
}

resource "aws_subnet" "app" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = local.subnets.app.cidr
  availability_zone       = "eu-north-1b"
  map_public_ip_on_launch = false

  tags = {
    Name = local.subnets.app.name
  }
}
