# Subnets for the VPC

resource "aws_subnet" "public-1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.1.0/24"                                  # cidr blocked changed to avoid overlap
  availability_zone       = data.aws_availability_zones.available.names[0] #"eu-west-2a"
  map_public_ip_on_launch = true

}

resource "aws_subnet" "public-2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.2.0/24"                                  # cidr blocked changed to avoid overlap
  availability_zone       = data.aws_availability_zones.available.names[1] #"eu-west-2b"
  map_public_ip_on_launch = true

}

# private subnets for the web and database layers

resource "aws_subnet" "web-1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.10.0/24"                                 # cidr blocked changed to avoid overlap
  availability_zone       = data.aws_availability_zones.available.names[0] #"eu-west-2a"
  map_public_ip_on_launch = false

}

resource "aws_subnet" "web-2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.11.0/24"
  availability_zone       = data.aws_availability_zones.available.names[1] #"eu-west-2b"
  map_public_ip_on_launch = false

}

resource "aws_subnet" "database-1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.20.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0] #"eu-west-2a"
  map_public_ip_on_launch = false

}

resource "aws_subnet" "database-2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = "10.0.21.0/24"
  availability_zone       = data.aws_availability_zones.available.names[1] #"eu-west-2b"
  map_public_ip_on_launch = false

}

