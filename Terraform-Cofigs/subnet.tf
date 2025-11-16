# Creating 1st Public Subnet
resource "aws_subnet" "public-subnet-1" {
  vpc_id                  = aws_vpc.demovpc.id
  cidr_block              = var.public_subnet1_cidr
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-2a"

  tags = {
    Name = "Public Subnet 1"
  }
}

# Creating 2nd Public Subnet
resource "aws_subnet" "public-subnet-2" {
  vpc_id                  = aws_vpc.demovpc.id
  cidr_block              = var.public_subnet2_cidr
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-2b"

  tags = {
    Name = "Public Subnet 2"
  }
}

# Creating 1st Application Subnet
resource "aws_subnet" "application-subnet-1" {
  vpc_id                  = aws_vpc.demovpc.id
  cidr_block              = var.private_app_subnet1_cidr
  map_public_ip_on_launch = false
  availability_zone       = "ap-south-2a"

  tags = {
    Name = "Application Subnet 1"
  }
}

# Creating 2nd Application Subnet
resource "aws_subnet" "application-subnet-2" {
  vpc_id                  = aws_vpc.demovpc.id
  cidr_block              = var.private_app_subnet2_cidr
  map_public_ip_on_launch = false
  availability_zone       = "ap-south-2b"

  tags = {
    Name = "Application Subnet 2"
  }
}

# Creating 1st Database Subnet
resource "aws_subnet" "database-subnet-1" {
  vpc_id            = aws_vpc.demovpc.id
  cidr_block        = var.private_db_subnet1_cidr
  availability_zone = "ap-south-2a"

  tags = {
    Name = "Database Subnet 1"
  }
}

# Creating 2nd Database Subnet
resource "aws_subnet" "database-subnet-2" {
  vpc_id            = aws_vpc.demovpc.id
  cidr_block        = var.private_db_subnet2_cidr
  availability_zone = "ap-south-2b"

  tags = {
    Name = "Database Subnet 2"
  }
}
